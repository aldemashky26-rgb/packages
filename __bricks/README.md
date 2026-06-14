# 🧱 Useful Bricks for easy code generation (structure & providers)

This repository contains standardized Mason bricks used across our Flutter ecosystem. These bricks automate the creation of Clean Architecture layers and Riverpod provider wiring to ensure consistency across the **Matrix POS** and **Etloob** apps.

## 🚀 1. Setup (One-Time)

You must have a `mason.yaml` file in your project root to use these bricks.

### Step 1: Install & Initialize Mason
```bash
# Install Mason CLI
dart pub global activate mason_cli

# Initialize Mason in your project (THIS CREATES mason.yaml)
mason init
```

### Step 2: Add Bricks
Once `mason.yaml` exists, you can add bricks in two ways:

#### Option A: Using CLI (Recommended)
This command automatically updates your `mason.yaml` file.

```bash
# Structure Brick: For Clean Architecture layers
mason add structure_brick --git-url https://gitlab.com/AdnanKuZ/packages.git --git-path __bricks/structure_brick

# Providers Brick: For Riverpod/Dependency wiring
mason add providers_brick --git-url https://gitlab.com/AdnanKuZ/packages.git --git-path __bricks/providers_brick

# App Initializer Brick: For Riverpod/Dependency wiring
mason add app_initializer_brick --git-url https://gitlab.com/AdnanKuZ/packages.git --git-path __bricks/app_initializer_brick
```

#### Option B: Manual Configuration (mason.yaml)
If you prefer to create or edit `mason.yaml` manually (or if `mason add` fails), create a file named `mason.yaml` in your project root with the following content:

**For Git (Standard Usage):**
```yaml
# mason.yaml
bricks:
  structure_brick:
    git:
      url: https://gitlab.com/AdnanKuZ/packages.git
      path: __bricks/structure_brick
  providers_brick:
    git:
      url: https://gitlab.com/AdnanKuZ/packages.git
      path: __bricks/providers_brick
```

**For Local Development:**
If you have the packages repo cloned locally:
```yaml
# mason.yaml
bricks:
  structure_brick:
    path: ../packages/__bricks/structure_brick
  providers_brick:
    path: ../packages/__bricks/providers_brick
```

After manually editing `mason.yaml`, run:
```bash
mason get
```

---

## 🏗️ 2. Using Structure Brick

The `structure_brick` generates a complete feature module following Clean Architecture principles.

### Command
```bash
mason make structure_brick
```

### Parameters
- **module_name**: The name of your feature (e.g., `login`, `products`, `settings`). Use snake_case.

### Output Structure
For a module named `auth`, it creates:
```
lib/features/auth/
├── auth.feature.dart          # Main feature entry point
└── src/
    ├── application/           # Logic & State
    │   ├── auth.api.dart     # Public API/Facade
    │   └── auth.facade.dart  # Implementation
    ├── domain/               # Business Rules
    │   ├── repositories/     # Interfaces
    │   └── params/          # Method parameters
    ├── data/                 # Implementation
    │   ├── repositories/     # Repository impl
    │   ├── remote/          # API definitions
    │   └── locale/          # Localization keys
    └── presentation/         # UI
        ├── pages/           # Screens
        └── widgets/         # Reusable components
```

---

## 🔌 3. Using Providers Brick

The `providers_brick` generates the "glue code" that connects our infrastructure packages (`core`, `network`) to your app using Riverpod.

### Command
```bash
mason make providers_brick
```

### Parameters
- **package**: Choose which package to generate providers for:
  - `core`: Generates storage, router, and localization providers.
  - `network`: Generates API client and connectivity providers.
- **modules**: (For `core` only) Specify which modules to generate or use `all`.

### Examples

**Generate Core Providers (Router, Storage, Localization):**
```bash
mason make providers_brick \
  --package core \
  --modules all \
  -o lib/core
```

**Generate Network Providers (Dio, Connectivity):**
```bash
mason make providers_brick \
  --package network \
  -o lib/core/network
```

---

## 🔄 4. Typical Workflow

When starting a new feature or setting up a project:

1.  **Initialize Project**:
    ```bash
    # 1. Generate Core Providers
    mason make providers_brick --package core --modules all -o lib/core

    # 2. Generate Network Providers
    mason make providers_brick --package network -o lib/core/network
    ```

2.  **Create a New Feature**:
    ```bash
    # Generate feature structure
    mason make structure_brick --module_name user_profile -o lib/features
    ```

3.  **Run Code Generation**:
    After generating files, always run build_runner to generate Riverpod and Freezed files:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

---

## 📝 Notes
- **Paths**: The `-o` (output) flag is optional but recommended to keep your project organized.
- **Conflict Handling**: Mason will ask before overwriting existing files.
- **Dependencies**: Ensure your `pubspec.yaml` has the required dependencies (`flutter_riverpod`, `riverpod_annotation`, `go_router`, etc.) as defined in the package READMEs.
