/// Represents the simplified, abstract connection status.
enum ConnectionStatus {
  connected,
  disconnected,
}

/// The Core Contract for monitoring network status.
/// Any feature requiring connection status should depend on this interface.
abstract class ConnectivityClient {
  /// Stream that emits a new [ConnectionStatus] whenever the network state changes.
  Stream<ConnectionStatus> get onConnectivityChanged;

  /// Performs a one-time check of the current connection status.
  Future<ConnectionStatus> checkConnectivity();
}