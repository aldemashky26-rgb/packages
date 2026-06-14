# Connection Providers Setup

This folder is reserved for app-level connection providers. The `network` package does not include app-specific providers because they depend on:

- App-specific dependency injection (Riverpod)
- App-specific configuration

## Setup at App Level

Create your connection providers in your app (e.g., `lib/core/providers/connection_providers.dart`):

```dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

part 'connection_providers.g.dart';

/// Provider for Connectivity instance
@Riverpod(keepAlive: true)
Connectivity connectivity(Ref ref) {
  return Connectivity();
}

/// Provider for ConnectivityClient
@Riverpod(keepAlive: true)
ConnectivityClient connectivityClient(Ref ref) {
  final connectivity = ref.read(connectivityProvider);
  return ConnectivityPlusClient(connectivity: connectivity);
}

/// StreamProvider for easier usage in widgets
@riverpod
Stream<ConnectionStatus> connectionStatus(Ref ref) {
  final client = ref.watch(connectivityClientProvider);
  return client.onConnectivityChanged;
}
```

## Usage Example

### Watching Connection Status (in a Widget)

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';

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
final client = ref.read(connectivityClientProvider);
final status = await client.checkConnectivity();

if (status == ConnectionStatus.connected) {
  // Proceed with network request
}
```
