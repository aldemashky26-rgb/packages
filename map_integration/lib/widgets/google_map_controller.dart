import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;

import '../controllers/controllers.index.dart';
import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';

/// Google Maps implementation of MapController
class GoogleMapController implements MapController {
  gm.GoogleMapController? _controller;
  final Map<String, gm.Marker> _markers = {};
  final Map<String, gm.Polyline> _polylines = {};

  /// Current map style JSON (for widget to use)
  String? _currentStyle;

  /// Get current map style
  String? get currentStyle => _currentStyle;

  /// Initialize with Google Maps controller
  void initialize(gm.GoogleMapController controller) {
    _controller = controller;
  }

  @override
  Future<void> animateCamera(MapCameraPosition position) async {
    _ensureInitialized();
    await _controller!.animateCamera(
      gm.CameraUpdate.newCameraPosition(
        gm.CameraPosition(
          target:
              gm.LatLng(position.target.latitude, position.target.longitude),
          zoom: position.zoom,
          tilt: position.tilt,
          bearing: position.bearing,
        ),
      ),
    );
  }

  @override
  Future<void> fitBounds(MapBounds bounds, {double padding = 50}) async {
    _ensureInitialized();
    await _controller!.animateCamera(
      gm.CameraUpdate.newLatLngBounds(
        gm.LatLngBounds(
          southwest: gm.LatLng(
            bounds.southwest.latitude,
            bounds.southwest.longitude,
          ),
          northeast: gm.LatLng(
            bounds.northeast.latitude,
            bounds.northeast.longitude,
          ),
        ),
        padding,
      ),
    );
  }

  @override
  Future<MapCameraPosition> getCameraPosition() async {
    _ensureInitialized();
    // Note: Google Maps Flutter doesn't provide direct access to camera position
    // This is a limitation of the current implementation
    throw UnimplementedError('getCameraPosition not yet implemented');
  }

  @override
  Future<MapBounds> getVisibleRegion() async {
    _ensureInitialized();
    final bounds = await _controller!.getVisibleRegion();
    return MapBounds(
      southwest: MapCoordinate(
        latitude: bounds.southwest.latitude,
        longitude: bounds.southwest.longitude,
      ),
      northeast: MapCoordinate(
        latitude: bounds.northeast.latitude,
        longitude: bounds.northeast.longitude,
      ),
    );
  }

  @override
  Future<void> addMarker(MapMarkerData marker) async {
    _ensureInitialized();
    final gmMarker = gm.Marker(
      markerId: gm.MarkerId(marker.id),
      position: gm.LatLng(marker.position.latitude, marker.position.longitude),
      infoWindow: gm.InfoWindow(
        title: marker.title,
        snippet: marker.snippet,
      ),
      rotation: marker.rotation ?? 0,
      draggable: marker.draggable,
      onTap: marker.onTap,
    );
    _markers[marker.id] = gmMarker;
  }

  @override
  Future<void> removeMarker(String markerId) async {
    _ensureInitialized();
    _markers.remove(markerId);
  }

  @override
  Future<void> updateMarker(MapMarkerData marker) async {
    await removeMarker(marker.id);
    await addMarker(marker);
  }

  @override
  Future<void> clearMarkers() async {
    _ensureInitialized();
    _markers.clear();
  }

  @override
  Future<void> addPolyline(MapPolylineData polyline) async {
    _ensureInitialized();
    final gmPolyline = gm.Polyline(
      polylineId: gm.PolylineId(polyline.id),
      points: polyline.points
          .map((coord) => gm.LatLng(coord.latitude, coord.longitude))
          .toList(),
      color: polyline.color,
      width: polyline.width.toInt(),
      geodesic: polyline.geodesic,
      patterns: polyline.pattern != null
          ? polyline.pattern!
              .map((p) => gm.PatternItem.dash(p.toDouble()))
              .toList()
          : [],
    );
    _polylines[polyline.id] = gmPolyline;
  }

  @override
  Future<void> removePolyline(String polylineId) async {
    _ensureInitialized();
    _polylines.remove(polylineId);
  }

  @override
  Future<void> clearPolylines() async {
    _ensureInitialized();
    _polylines.clear();
  }

 

  @override
  Future<void> setMapStyle(String? style) async {
    _ensureInitialized();
    // Store style for widget to use via GoogleMap.style parameter
    // The deprecated setMapStyle on controller is no longer recommended
    _currentStyle = style;
  }



  @override
  void dispose() {
    _markers.clear();
    _polylines.clear();
    _controller = null;
  }

  /// Get current markers (for widget use)
  Set<gm.Marker> get markers => _markers.values.toSet();

  /// Get current polylines (for widget use)
  Set<gm.Polyline> get polylines => _polylines.values.toSet();

  void _ensureInitialized() {
    if (_controller == null) {
      throw MapInitializationException(
        message: 'Map controller not initialized',
      );
    }
  }
}
