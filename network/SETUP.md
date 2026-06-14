
## 🚀 Setup Instructions

### 1️⃣ Network Client Setup

#### Step 1: Create Environment Config (Optional)

If you use environment variables for API configuration:

```env
# .env
API_BASE_URL=https://api.example.com
API_TIMEOUT=30000
```

#### Step 2: Create `lib/core/network/network_providers.dart`

```dart
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

// Import your auth provider (if you have one)
// import '../../features/auth/application/auth_provider.dart';

part 'network_providers.g.dart';

/// Provider for Dio instance
@Riverpod(keepAlive: true)
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_BASE_URL'] ?? 'https://api.example.com',
      connectTimeout: Duration(
        milliseconds: int.parse(dotenv.env['API_TIMEOUT'] ?? '30000'),
      ),
      receiveTimeout: Duration(
        milliseconds: int.parse(dotenv.env['API_TIMEOUT'] ?? '30000'),
      ),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  return dio;
}

/// Provider for logging interceptor
@riverpod
LoggingInterceptor loggingInterceptor(LoggingInterceptorRef ref) {
  return LoggingInterceptor();
}

/// Provider for API interceptor (adds auth headers, locale, etc.)
@riverpod
ApiInterceptor apiInterceptor(ApiInterceptorRef ref) {
  return ApiInterceptor(
    // Get auth token from your auth provider
    tokenGetter: () async {
      // Example: Get token from auth provider
      // final authState = ref.read(authProvider);
      // return authState.token;
      return null; // TODO: Implement token retrieval
    },
    // Get locale from your locale provider
    localeGetter: () async {
      // Example: Get locale from locale provider
      // final locale = ref.read(currentLocaleProvider).value;
      // return locale?.languageCode;
      return 'en'; // TODO: Implement locale retrieval
    },
  );
}

/// Provider for network client
@Riverpod(keepAlive: true)
NetworkClient networkClient(NetworkClientRef ref) {
  final dio = ref.watch(dioClientProvider);
  final apiInterceptor = ref.watch(apiInterceptorProvider);
  final loggingInterceptor = ref.watch(loggingInterceptorProvider);

  return DioNetworkClient(
    dio,
    [
      apiInterceptor,
      loggingInterceptor,
    ],
  );
}
```

#### Step 3: Load Environment Variables in `main.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  await dotenv.load(fileName: '.env');
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
```

#### Step 4: Generate Providers

```bash
dart run build_runner build --delete-conflicting-outputs
```

#### Usage

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';
import 'core/network/network_providers.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(networkClientProvider);
    
    return ElevatedButton(
      onPressed: () async {
        final result = await client.request(
          '/users',
          method: HttpMethod.get,
        );
        
        result.when(
          success: (response) => print('Success: ${response.data}'),
          failure: (error) => print('Error: $error'),
        );
      },
      child: const Text('Fetch Users'),
    );
  }
}
```

---

### 2️⃣ Connectivity Setup

#### Step 1: Create `lib/core/network/connectivity_providers.dart`

```dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

part 'connectivity_providers.g.dart';

/// Provider for connectivity plugin instance
@Riverpod(keepAlive: true)
Connectivity connectivity(ConnectivityRef ref) {
  return Connectivity();
}

/// Provider for connectivity client
@Riverpod(keepAlive: true)
ConnectivityClient connectivityClient(ConnectivityClientRef ref) {
  final connectivity = ref.watch(connectivityProvider);
  return ConnectivityPlusClient(connectivity);
}

/// Provider for connection status stream
@riverpod
Stream<ConnectivityStatus> connectionStatus(ConnectionStatusRef ref) {
  final client = ref.watch(connectivityClientProvider);
  return client.onStatusChange;
}
```

#### Step 2: Generate Providers

```bash
dart run build_runner build --delete-conflicting-outputs
```

#### Usage

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';
import 'core/network/connectivity_providers.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(connectionStatusProvider);
    
    return statusAsync.when(
      data: (status) {
        if (status == ConnectivityStatus.disconnected) {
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

---

### 3️⃣ Data Source Setup (for features)

Create data sources in your feature modules:

```dart
// lib/features/users/data/remote/users_remote.dart
import 'package:network/network.dart';
import '../../../domain/entities/user.dart';

class UsersRemote extends DataSource {
  UsersRemote(super.client);

  Future<Result<List<User>>> getUsers() async {
    return handleRequest<List<User>>(
      () async {
        final response = await client.request(
          '/users',
          method: HttpMethod.get,
        );
        
        return response.when(
          success: (resp) {
            final List<dynamic> data = resp.data;
            final users = data.map((json) => User.fromJson(json)).toList();
            return Result.success(data: users);
          },
          failure: (error) => Result.failure(error: error),
        );
      },
    );
  }

  Future<Result<User>> getUserById(String id) async {
    return handleRequest<User>(
      () async {
        final response = await client.request(
          '/users/$id',
          method: HttpMethod.get,
        );
        
        return response.when(
          success: (resp) {
            final user = User.fromJson(resp.data);
            return Result.success(data: user);
          },
          failure: (error) => Result.failure(error: error),
        );
      },
    );
  }

  Future<Result<User>> createUser(Map<String, dynamic> userData) async {
    return handleRequest<User>(
      () async {
        final response = await client.request(
          '/users',
          method: HttpMethod.post,
          body: userData,
        );
        
        return response.when(
          success: (resp) {
            final user = User.fromJson(resp.data);
            return Result.success(data: user);
          },
          failure: (error) => Result.failure(error: error),
        );
      },
    );
  }
}
```

Provider for the data source:

```dart
// lib/features/users/data/remote/users_remote_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/network_providers.dart';
import 'users_remote.dart';

part 'users_remote_provider.g.dart';

@riverpod
UsersRemote usersRemote(UsersRemoteRef ref) {
  final client = ref.watch(networkClientProvider);
  return UsersRemote(client);
}
```

---

### 4️⃣ Repository Setup (for features)

Create repositories in your feature modules:

```dart
// lib/features/users/data/repositories/users_repository.dart
import 'package:network/network.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/i_users_repository.dart';
import '../remote/users_remote.dart';

class UsersRepository extends Repository implements IUsersRepository {
  final UsersRemote _remote;

  UsersRepository(this._remote);

  @override
  Future<Result<List<User>>> getUsers() async {
    return handleRequest(() => _remote.getUsers());
  }

  @override
  Future<Result<User>> getUserById(String id) async {
    return handleRequest(() => _remote.getUserById(id));
  }

  @override
  Future<Result<User>> createUser(Map<String, dynamic> userData) async {
    return handleRequest(() => _remote.createUser(userData));
  }
}
```

Provider for the repository:

```dart
// lib/features/users/data/repositories/users_repository_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/i_users_repository.dart';
import '../remote/users_remote_provider.dart';
import 'users_repository.dart';

part 'users_repository_provider.g.dart';

@riverpod
IUsersRepository usersRepository(UsersRepositoryRef ref) {
  final remote = ref.watch(usersRemoteProvider);
  return UsersRepository(remote);
}
```

---

### 5️⃣ Using PageState in UI

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';

// Your feature provider
@riverpod
class UsersController extends _$UsersController {
  @override
  PageState<List<User>> build() {
    loadUsers();
    return PageState.init();
  }

  Future<void> loadUsers() async {
    state = PageState.loading();
    
    final repo = ref.read(usersRepositoryProvider);
    final result = await repo.getUsers();
    
    result.when(
      success: (users) {
        if (users.isEmpty) {
          state = PageState.empty();
        } else {
          state = PageState.success(data: users);
        }
      },
      failure: (error) {
        state = PageState.failure(error: error);
      },
    );
  }
}

// In your widget
class UsersPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(usersControllerProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: state.when(
        init: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        success: (users) => ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return ListTile(
              title: Text(user.name),
              subtitle: Text(user.email),
            );
          },
        ),
        empty: () => const Center(child: Text('No users found')),
        failure: (error) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: $error'),
              ElevatedButton(
                onPressed: () => ref.read(usersControllerProvider.notifier).loadUsers(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 📁 Project Structure

After setup, your app should look like:

```
your_app/
├── lib/
│   ├── core/
│   │   └── network/
│   │       ├── network_providers.dart        # ← Create this
│   │       ├── network_providers.g.dart      # ← Generated
│   │       ├── connectivity_providers.dart   # ← Create this
│   │       └── connectivity_providers.g.dart # ← Generated
│   ├── features/
│   │   └── users/
│   │       ├── data/
│   │       │   ├── remote/
│   │       │   │   ├── users_remote.dart           # ← DataSource
│   │       │   │   ├── users_remote_provider.dart
│   │       │   │   └── users_remote_provider.g.dart
│   │       │   └── repositories/
│   │       │       ├── users_repository.dart       # ← Repository
│   │       │       ├── users_repository_provider.dart
│   │       │       └── users_repository_provider.g.dart
│   │       ├── domain/
│   │       │   ├── entities/
│   │       │   │   └── user.dart
│   │       │   └── repositories/
│   │       │       └── i_users_repository.dart     # ← Interface
│   │       ├── application/
│   │       │   ├── users_controller.dart           # ← State management
│   │       │   └── users_controller.g.dart
│   │       └── presentation/
│   │           └── pages/
│   │               └── users_page.dart
│   └── main.dart
├── .env                                             # ← Environment variables
└── pubspec.yaml
```

---