import 'package:flutter/material.dart';

import '../models/models.index.dart';
import '../services/services.index.dart';

/// A widget for picking a location on the map
class LocationPicker extends StatefulWidget {
  /// Initial location to center the map
  final MapCoordinate? initialLocation;

  /// Callback when location is confirmed
  final void Function(MapCoordinate location, MapAddress? address)?
      onLocationPicked;

  /// Optional geocoding service for reverse geocoding
  final GeocodingService? geocodingService;

  /// Text for confirm button
  final String confirmButtonText;

  /// Hint text for search field
  final String searchHintText;

  const LocationPicker({
    super.key,
    this.initialLocation,
    this.onLocationPicked,
    this.geocodingService,
    this.confirmButtonText = 'Confirm Location',
    this.searchHintText = 'Search location',
  });

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  late MapCoordinate _selectedLocation;
  MapAddress? _selectedAddress;
  bool _isLoadingAddress = false;

  @override
  void initState() {
    super.initState();
    _selectedLocation = widget.initialLocation ??
        const MapCoordinate(latitude: 0, longitude: 0);
  }

  /// Updates the selected location and fetches address
  /// Call this method when map position changes
  void updateLocation(MapCoordinate location) {
    setState(() {
      _selectedLocation = location;
      _isLoadingAddress = true;
    });

    if (widget.geocodingService != null) {
      widget.geocodingService!.reverseGeocode(location).then((address) {
        if (mounted) {
          setState(() {
            _selectedAddress = address;
            _isLoadingAddress = false;
          });
        }
      }).catchError((_) {
        if (mounted) {
          setState(() {
            _isLoadingAddress = false;
          });
        }
      });
    } else {
      setState(() {
        _isLoadingAddress = false;
      });
    }
  }

  void _confirmLocation() {
    widget.onLocationPicked?.call(_selectedLocation, _selectedAddress);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick Location'),
        actions: [
          TextButton(
            onPressed: _confirmLocation,
            child: Text(
              widget.confirmButtonText,
              style: TextStyle(color: theme.colorScheme.onPrimary),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar placeholder
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: widget.searchHintText,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          // Map placeholder
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.map, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'Map implementation goes here',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Selected: ${_selectedLocation.latitude.toStringAsFixed(6)}, '
                    '${_selectedLocation.longitude.toStringAsFixed(6)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),

          // Address display
          if (_selectedAddress != null || _isLoadingAddress)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: _isLoadingAddress
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Selected Address:',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(_selectedAddress!.formattedAddress),
                      ],
                    ),
            ),
        ],
      ),
    );
  }
}
