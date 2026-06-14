## 0.0.1

* Initial release

### Features
* **Map Controller Interface** - Platform-agnostic map control abstraction
  - Camera animations and bounds fitting
  - Marker management (add, remove, update, clear)
  - Polyline drawing with customization
  - Map type and style configuration

* **Google Maps Implementation** - Production-ready Google Maps integration
  - Full controller implementation
  - Marker and polyline rendering
  - Style management via `currentStyle` property

* **Models** - Comprehensive data models
  - `MapCoordinate` with validation, copyWith, JSON serialization
  - `MapBounds` with center, contains, extend, union operations
  - `MapCameraPosition` with zoom, tilt, bearing support
  - `MapMarkerData` with icons, anchors, callbacks, drag support
  - `MapPolylineData` with caps, joints, patterns, visibility
  - `MapAddress` with structured address components

* **Geocoding Service** - Address/coordinate conversion
  - `geocodeAddress()` - Address to coordinates
  - `reverseGeocode()` - Coordinates to address
  - `searchPlaces()` - Place search functionality

* **Coordinate Utilities** - Geographic calculations
  - `calculateDistance()` - Haversine formula distance
  - `calculateBearing()` - Compass bearing (0-360°)
  - `calculateMidpoint()` - Center between two points
  - `calculateBounds()` - Bounding box for points
  - `moveCoordinate()` - Move by distance and bearing

* **Route Utilities** - Route-specific calculations
  - `calculateRouteDistance()` - Total route length
  - `estimateTravelTime()` - ETA based on speed
  - `formatDistance()` - Human-readable distance
  - `formatDuration()` - Human-readable duration
  - `decodePolyline()` - Google encoded polyline decoder
  - `encodePolyline()` - Google polyline encoder
  - `simplifyRoute()` - Douglas-Peucker simplification

* **Map Styling** - Pre-built themes
  - Standard, Silver, Retro, Dark, Night, Aubergine

* **Location Picker Widget** - Ready-to-use location selection UI
  - Search bar integration
  - Address display
  - Customizable confirm button

* **Exception Handling** - Typed exception hierarchy
  - `MapException` base class
  - `GeocodingException`, `ReverseGeocodingException`
  - `MapInitializationException`
  - `LocationPickerException`
  - `MarkerException`, `PolylineException`

### Testing
* 32 unit tests covering models, utilities, and exceptions
