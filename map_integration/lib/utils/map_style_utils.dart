import '../models/models.index.dart';

/// Utility class for map styling
class MapStyleUtils {
  MapStyleUtils._();

  /// Get JSON style for different themes
  static String? getStyleForTheme(MapTheme theme) {
    return switch (theme) {
      MapTheme.standard => null,
      MapTheme.silver => _silverStyle,
      MapTheme.retro => _retroStyle,
      MapTheme.dark => _darkStyle,
      MapTheme.night => _nightStyle,
      MapTheme.aubergine => _aubergineStyle,
    };
  }

  // Google Maps style JSON strings
  static const String _silverStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#f5f5f5"}]
    },
    {
      "elementType": "labels.icon",
      "stylers": [{"visibility": "off"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#616161"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#f5f5f5"}]
    }
  ]
  ''';

  static const String _retroStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#ebe3cd"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#523735"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#f5f1e6"}]
    }
  ]
  ''';

  static const String _darkStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#212121"}]
    },
    {
      "elementType": "labels.icon",
      "stylers": [{"visibility": "off"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#757575"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#212121"}]
    }
  ]
  ''';

  static const String _nightStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#242f3e"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#746855"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#242f3e"}]
    }
  ]
  ''';

  static const String _aubergineStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#1d2c4d"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#8ec3b9"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#1a3646"}]
    }
  ]
  ''';
}
