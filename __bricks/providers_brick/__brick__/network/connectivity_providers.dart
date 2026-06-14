import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

part 'connectivity_providers.g.dart';

/// Provider for connectivity plugin instance
@Riverpod(keepAlive: true)
Connectivity connectivity(Ref ref) {
  return Connectivity();
}

/// Provider for connectivity client
@Riverpod(keepAlive: true)
ConnectivityClient connectivityClient(Ref ref) {
  final connectivity = ref.watch(connectivityProvider);
  return ConnectivityPlusClient(connectivity);
}

/// Provider for connection status stream
@riverpod
Stream<ConnectivityStatus> connectionStatus(Ref ref) {
  final client = ref.watch(connectivityClientProvider);
  return client.onStatusChange;
}
