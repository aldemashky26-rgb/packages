import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

void main() {
  group('ConnectionStatus', () {
    test('should have connected and disconnected values', () {
      expect(ConnectionStatus.values.length, 2);
      expect(ConnectionStatus.values, contains(ConnectionStatus.connected));
      expect(ConnectionStatus.values, contains(ConnectionStatus.disconnected));
    });
  });

  group('ConnectivityPlusClient', () {
    late MockConnectivity mockConnectivity;
    late ConnectivityPlusClient client;

    setUp(() {
      mockConnectivity = MockConnectivity();
      client = ConnectivityPlusClient(connectivity: mockConnectivity);
    });

    group('constructor', () {
      test('should create with provided Connectivity instance', () {
        final customConnectivity = MockConnectivity();
        final customClient = ConnectivityPlusClient(connectivity: customConnectivity);
        expect(customClient, isA<ConnectivityPlusClient>());
      });

      test('should create with default Connectivity when not provided', () {
        final defaultClient = ConnectivityPlusClient();
        expect(defaultClient, isA<ConnectivityPlusClient>());
      });
    });

    group('_mapResult', () {
      test('should return disconnected when list is empty', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => <ConnectivityResult>[]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.disconnected);
      });

      test('should return disconnected when contains ConnectivityResult.none', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.none]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.disconnected);
      });

      test('should return connected when contains wifi', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.wifi]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.connected);
      });

      test('should return connected when contains mobile', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.mobile]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.connected);
      });

      test('should return connected when contains ethernet', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.ethernet]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.connected);
      });

      test('should return connected when contains multiple connection types', () async {
        when(() => mockConnectivity.checkConnectivity()).thenAnswer(
          (_) async => [
            ConnectivityResult.wifi,
            ConnectivityResult.mobile,
          ],
        );

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.connected);
      });

      test('should return disconnected when contains none with other types', () async {
        when(() => mockConnectivity.checkConnectivity()).thenAnswer(
          (_) async => [
            ConnectivityResult.none,
            ConnectivityResult.wifi,
          ],
        );

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.disconnected);
      });
    });

    group('checkConnectivity', () {
      test('should return ConnectionStatus from checkConnectivity', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.wifi]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.connected);
        verify(() => mockConnectivity.checkConnectivity()).called(1);
      });

      test('should handle empty connectivity results', () async {
        when(() => mockConnectivity.checkConnectivity())
            .thenAnswer((_) async => <ConnectivityResult>[]);

        final status = await client.checkConnectivity();
        expect(status, ConnectionStatus.disconnected);
      });
    });

    group('onConnectivityChanged', () {
      test('should emit ConnectionStatus from connectivity stream', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;
        expect(stream, isA<Stream<ConnectionStatus>>());

        // Emit wifi connection
        controller.add([ConnectivityResult.wifi]);
        await expectLater(
          stream,
          emits(ConnectionStatus.connected),
        );

        // Emit disconnected
        controller.add([ConnectivityResult.none]);
        await expectLater(
          stream,
          emits(ConnectionStatus.disconnected),
        );

        await controller.close();
      });

      test('should only emit distinct values', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;
        final emittedValues = <ConnectionStatus>[];

        final subscription = stream.listen((status) {
          emittedValues.add(status);
        });

        // Emit same status multiple times
        controller.add([ConnectivityResult.wifi]);
        controller.add([ConnectivityResult.wifi]);
        controller.add([ConnectivityResult.wifi]);

        await Future.delayed(const Duration(milliseconds: 100));

        // Should only emit once due to distinct()
        expect(emittedValues.length, 1);
        expect(emittedValues.first, ConnectionStatus.connected);

        // Emit different status
        controller.add([ConnectivityResult.none]);
        await Future.delayed(const Duration(milliseconds: 100));

        // Should emit the new distinct value
        expect(emittedValues.length, 2);
        expect(emittedValues.last, ConnectionStatus.disconnected);

        await subscription.cancel();
        await controller.close();
      });

      test('should map wifi to connected', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;

        controller.add([ConnectivityResult.wifi]);
        await expectLater(stream, emits(ConnectionStatus.connected));

        await controller.close();
      });

      test('should map mobile to connected', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;

        controller.add([ConnectivityResult.mobile]);
        await expectLater(stream, emits(ConnectionStatus.connected));

        await controller.close();
      });

      test('should map ethernet to connected', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;

        controller.add([ConnectivityResult.ethernet]);
        await expectLater(stream, emits(ConnectionStatus.connected));

        await controller.close();
      });

      test('should map none to disconnected', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;

        controller.add([ConnectivityResult.none]);
        await expectLater(stream, emits(ConnectionStatus.disconnected));

        await controller.close();
      });

      test('should map empty list to disconnected', () async {
        final controller = StreamController<List<ConnectivityResult>>();
        when(() => mockConnectivity.onConnectivityChanged)
            .thenAnswer((_) => controller.stream);

        final stream = client.onConnectivityChanged;

        controller.add(<ConnectivityResult>[]);
        await expectLater(stream, emits(ConnectionStatus.disconnected));

        await controller.close();
      });
    });

    group('ConnectivityClient interface', () {
      test('should implement ConnectivityClient', () {
        expect(client, isA<ConnectivityClient>());
      });

      test('should have onConnectivityChanged stream', () {
        expect(client.onConnectivityChanged, isA<Stream<ConnectionStatus>>());
      });

      test('should have checkConnectivity method', () {
        expect(client.checkConnectivity(), isA<Future<ConnectionStatus>>());
      });
    });
  });
}

class MockConnectivity extends Mock implements Connectivity {}
