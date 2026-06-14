import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  return ConnectivityPlusClient(connectivity: connectivity);
}

/// Provider for connection status stream
/// Note: Using StreamProvider directly instead of @riverpod annotation
/// because Stream types sometimes cause issues with code generation
final connectionStatusProvider = StreamProvider.autoDispose<ConnectionStatus>((
  ref,
) {
  final client = ref.watch(connectivityClientProvider);
  return client.onConnectivityChanged;
});
