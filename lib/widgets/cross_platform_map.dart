// lib/widgets/cross_platform_map.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CrossPlatformMap extends StatelessWidget {
  final Set<Marker> markers;
  final LatLng initialPosition;
  final Function(GoogleMapController)? onMapCreated;

  const CrossPlatformMap({
    Key? key,
    required this.markers,
    required this.initialPosition,
    this.onMapCreated,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if running on web
    if (kIsWeb) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: GoogleMap(
            onMapCreated: onMapCreated,
            initialCameraPosition: CameraPosition(
              target: initialPosition,
              zoom: 14.0,
            ),
            markers: markers,
            // Web-specific optimizations
            zoomControlsEnabled: true,
            mapToolbarEnabled: false,
            myLocationButtonEnabled: false, // Issues on web
            gestureRecognizers: {}, // Better web performance
          ),
        ),
      );
    }
    
    // Mobile (Android/iOS) implementation
    return GoogleMap(
      onMapCreated: onMapCreated,
      initialCameraPosition: CameraPosition(
        target: initialPosition,
        zoom: 14.0,
      ),
      markers: markers,
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }
}
