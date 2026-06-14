# Connection Module

This module provides a simplified interface for monitoring network connectivity.

## Overview

- `ConnectivityClient`: Abstract interface defining the contract for connection monitoring.
- `ConnectivityPlusClient`: Implementation using the `connectivity_plus` package.
- `ConnectionStatus`: Enum representing the simplified connection state (`connected`, `disconnected`).

## Setup

The `ConnectivityClient` should be set up at the app level using your dependency injection framework (e.g., Riverpod). See `providers/README.md` for setup instructions.

## Usage

### Watching Connection Status (in a Widget)

To listen to connection changes in a widget, use `ref.watch` on a stream provider or listen to the stream directly.

```dart
// In your widget (assuming you've set up connectionStatusProvider at app level)
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionStatus = ref.watch(connectionStatusProvider);

    return connectionStatus.when(
      data: (status) {
        if (status == ConnectionStatus.disconnected) {
           return const Text('No Internet Connection');
        }
        return const Text('Connected');
      },
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}
```

### Checking Connection Status (One-time)

```dart
// Assuming you've set up connectivityClientProvider at app level
final client = ref.read(connectivityClientProvider);
final status = await client.checkConnectivity();

if (status == ConnectionStatus.connected) {
  // Proceed with network request
}
```

### Direct Usage (Without Providers)

You can also use `ConnectivityPlusClient` directly without providers:

```dart
final client = ConnectivityPlusClient();
final status = await client.checkConnectivity();

// Listen to connection changes
client.onConnectivityChanged.listen((status) {
  print('Connection status: $status');
});
```

## Implementation Details

The `ConnectivityPlusClient` handles `connectivity_plus` version 7+ changes, where `checkConnectivity` returns a `List<ConnectivityResult>`. It simplifies the result:
- If the list is empty or contains `ConnectivityResult.none`, the status is `ConnectionStatus.disconnected`.
- Otherwise, it is `ConnectionStatus.connected`.

