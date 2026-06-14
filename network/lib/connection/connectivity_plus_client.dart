import 'package:connectivity_plus/connectivity_plus.dart';
import 'connectivity_client.dart';

/// Concrete implementation of [ConnectivityClient] using the 'connectivity_plus' package.
class ConnectivityPlusClient implements ConnectivityClient {
  final Connectivity _connectivity;

  ConnectivityPlusClient({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  /// Maps the detailed status from connectivity_plus to the simplified [ConnectionStatus].
  ConnectionStatus _mapResult(List<ConnectivityResult> results) {
    // If the list is empty or only contains 'none', we are disconnected.
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      return ConnectionStatus.disconnected;
    }
    // Otherwise, we have at least one active connection type.
    return ConnectionStatus.connected;
  }

  @override
  Stream<ConnectionStatus> get onConnectivityChanged {
    // We transform the stream provided by connectivity_plus to our simplified enum.
    return _connectivity.onConnectivityChanged
        .map(_mapResult)
        // Ensure that we only emit distinct values to avoid unnecessary rebuilds/logic runs
        .distinct();
  }

  @override
  Future<ConnectionStatus> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    return _mapResult(results);
  }
}
