# Auto-Skeleton Loader

A Flutter package that automatically converts any widget into a skeleton loader with shimmer effect when loading.

## Features

- 🎨 **Automatic Conversion**: Converts any widget into a skeleton loader automatically
- ✨ **Shimmer Effect**: Beautiful animated shimmer effect
- 🎯 **Zero Configuration**: Works out of the box with sensible defaults
- 🎨 **Customizable**: Fully customizable colors, duration, direction, and opacity
- 🚫 **Interaction Control**: Option to disable user interaction during loading
- 📱 **Framework Agnostic**: No dependency on specific state management solutions

## Installation

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  ui:
    path: ../ui  # Adjust path as needed
```

## Quick Start

### Basic Usage

Wrap your widget with `AutoSkeletonLoader`:

```dart
import 'package:ui/ui.dart';

class MyPage extends StatelessWidget {
  final bool isLoading;

  const MyPage({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return AutoSkeletonLoader(
      isLoading: isLoading,
      child: Scaffold(
        appBar: AppBar(title: const Text('My Page')),
        body: Column(
          children: [
            ListTile(title: Text('Item 1')),
            ListTile(title: Text('Item 2')),
            ListTile(title: Text('Item 3')),
          ],
        ),
      ),
    );
  }
}
```

### With State Management

```dart
import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

class DataPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: dataLoadingStream,
      builder: (context, snapshot) {
        final isLoading = snapshot.data ?? false;
        
        return AutoSkeletonLoader(
          isLoading: isLoading,
          child: YourActualContent(),
        );
      },
    );
  }
}
```

## Customization

### Custom Colors

```dart
AutoSkeletonLoader(
  isLoading: isLoading,
  baseColor: const Color(0xFFCCCCCC),
  highlightColor: const Color(0xFFFFFFFF),
  child: YourWidget(),
)
```

### Custom Shimmer Duration

```dart
AutoSkeletonLoader(
  isLoading: isLoading,
  shimmerDuration: const Duration(milliseconds: 2000),
  child: YourWidget(),
)
```

### Custom Shimmer Direction

```dart
AutoSkeletonLoader(
  isLoading: isLoading,
  shimmerDirection: ShimmerDirection.ttb, // Top to bottom
  child: YourWidget(),
)
```

Available directions:
- `ShimmerDirection.ltr` - Left to right (default)
- `ShimmerDirection.rtl` - Right to left
- `ShimmerDirection.ttb` - Top to bottom
- `ShimmerDirection.btt` - Bottom to top

### Custom Opacity

```dart
AutoSkeletonLoader(
  isLoading: isLoading,
  opacity: 0.8, // 0.0 to 1.0
  child: YourWidget(),
)
```

### Allow Interaction During Loading

```dart
AutoSkeletonLoader(
  isLoading: isLoading,
  ignorePointer: false, // Allow user interaction
  child: YourWidget(),
)
```

## Complete Example

```dart
import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

class ExamplePage extends StatefulWidget {
  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Simulate data loading
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Auto Skeleton Example'),
      ),
      body: AutoSkeletonLoader(
        isLoading: _isLoading,
        baseColor: const Color(0xFFE0E0E0),
        highlightColor: const Color(0xFFF5F5F5),
        shimmerDuration: const Duration(milliseconds: 1500),
        shimmerDirection: ShimmerDirection.ltr,
        opacity: 0.6,
        ignorePointer: true,
        child: ListView(
          children: [
            ListTile(
              leading: CircleAvatar(child: Text('A')),
              title: Text('Item 1'),
              subtitle: Text('Subtitle 1'),
            ),
            ListTile(
              leading: CircleAvatar(child: Text('B')),
              title: Text('Item 2'),
              subtitle: Text('Subtitle 2'),
            ),
            ListTile(
              leading: CircleAvatar(child: Text('C')),
              title: Text('Item 3'),
              subtitle: Text('Subtitle 3'),
            ),
          ],
        ),
      ),
    );
  }
}
```

## How It Works

The `AutoSkeletonLoader` widget:

1. **When `isLoading` is false**: Shows the child widget normally
2. **When `isLoading` is true**:
   - Applies a grayscale color filter to the child
   - Reduces opacity to create a skeleton-like appearance
   - Applies an animated shimmer effect
   - Optionally disables user interaction

The shimmer effect uses a `ShaderMask` with an animated `LinearGradient` that moves across the widget, creating the shimmer animation.

## API Reference

### AutoSkeletonLoader

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `isLoading` | `bool` | **required** | Whether to show skeleton loader |
| `child` | `Widget` | **required** | Widget to convert to skeleton |
| `baseColor` | `Color` | `Color(0xFFE0E0E0)` | Base color for skeleton |
| `highlightColor` | `Color` | `Color(0xFFF5F5F5)` | Highlight color for shimmer |
| `shimmerDuration` | `Duration` | `1500ms` | Shimmer animation duration |
| `shimmerDirection` | `ShimmerDirection` | `ltr` | Shimmer animation direction |
| `opacity` | `double` | `0.6` | Opacity of skeleton (0.0-1.0) |
| `ignorePointer` | `bool` | `true` | Disable interaction when loading |

### SkeletonShimmer

A standalone shimmer widget that can be used independently:

```dart
SkeletonShimmer(
  baseColor: Colors.grey[300]!,
  highlightColor: Colors.grey[100]!,
  duration: Duration(milliseconds: 1500),
  direction: ShimmerDirection.ltr,
  child: YourWidget(),
)
```

## Best Practices

1. **Use with meaningful loading states**: Only show skeleton when actually loading data
2. **Match your app's design**: Customize colors to match your app's theme
3. **Consider performance**: The shimmer animation is lightweight, but avoid using on very complex widgets
4. **Test on different screens**: Ensure skeleton looks good on various screen sizes

## Troubleshooting

### Shimmer not visible
- Check that `isLoading` is `true`
- Verify `opacity` is not too low
- Ensure `baseColor` and `highlightColor` have sufficient contrast

### Performance issues
- Consider reducing `shimmerDuration` for faster animation
- Avoid wrapping very complex widget trees
- Use `ignorePointer: true` to prevent unnecessary rebuilds

## License

See LICENSE file for details.
