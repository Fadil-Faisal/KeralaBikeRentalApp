import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../models/bike_models.dart';
import '../../utils/colors.dart';
import '../booking/booking_screen.dart';

class BikeMapScreen extends StatefulWidget {
  const BikeMapScreen({Key? key}) : super(key: key);

  @override
  State<BikeMapScreen> createState() => _BikeMapScreenState();
}

class _BikeMapScreenState extends State<BikeMapScreen> {
  GoogleMapController? _mapController;
  Location _location = Location();
  Set<Marker> _markers = {};
  List<BikeModel> _availableBikes = [];
  
  // Kozhikode coordinates
  static const LatLng _kozhikodeCenter = LatLng(11.2588, 75.7804);
  static const String _bikesKey = 'bikes_data';

  @override
  void initState() {
    super.initState();
    _initializeLocation();
    _loadAvailableBikes();
  }

  Future<void> _initializeLocation() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;
    }

    PermissionStatus permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) return;
    }
  }

  Future<void> _loadAvailableBikes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bikesJson = prefs.getString(_bikesKey);
      
      List<BikeModel> bikes;
      
      if (bikesJson == null) {
        // Create sample bikes if none exist
        bikes = _createSampleBikes();
        await _saveBikesToStorage(bikes);
      } else {
        final bikesList = jsonDecode(bikesJson) as List;
        bikes = bikesList
            .map((bikeMap) => BikeModel.fromMap(bikeMap as Map<String, dynamic>))
            .where((bike) => bike.isAvailable && bike.district == 'Kozhikode')
            .toList();
      }
      
      setState(() {
        _availableBikes = bikes;
        _createMarkers();
      });
    } catch (e) {
      print('Error loading bikes: $e');
      // Create sample bikes as fallback
      final sampleBikes = _createSampleBikes();
      setState(() {
        _availableBikes = sampleBikes;
        _createMarkers();
      });
    }
  }

  List<BikeModel> _createSampleBikes() {
    return [
      BikeModel(
        id: 'bike_001',
        brand: 'Ather',
        model: '450X',
        description: 'Premium electric scooter with smart features',
        location: const LatLng(11.2588, 75.7804), // Kozhikode center
        batteryPercentage: 85,
        rangeKm: 85.0,
        topSpeed: 80.0,
        hourlyRate: 150.0,
        imageUrl: 'https://example.com/ather450x.jpg',
        isAvailable: true,
        district: 'Kozhikode',
        createdAt: DateTime.now(),
      ),
      BikeModel(
        id: 'bike_002',
        brand: 'Ola',
        model: 'S1 Pro',
        description: 'High-performance electric scooter',
        location: const LatLng(11.2500, 75.7700), // Near Kozhikode
        batteryPercentage: 65,
        rangeKm: 181.0,
        topSpeed: 115.0,
        hourlyRate: 200.0,
        imageUrl: 'https://example.com/olas1pro.jpg',
        isAvailable: true,
        district: 'Kozhikode',
        createdAt: DateTime.now(),
      ),
      BikeModel(
        id: 'bike_003',
        brand: 'TVS',
        model: 'iQube Electric',
        description: 'Smart electric scooter with connected features',
        location: const LatLng(11.2700, 75.7900), // Another Kozhikode location
        batteryPercentage: 45,
        rangeKm: 75.0,
        topSpeed: 78.0,
        hourlyRate: 120.0,
        imageUrl: 'https://example.com/tvs_iqube.jpg',
        isAvailable: true,
        district: 'Kozhikode',
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> _saveBikesToStorage(List<BikeModel> bikes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bikesJson = jsonEncode(bikes.map((bike) => bike.toMap()).toList());
      await prefs.setString(_bikesKey, bikesJson);
    } catch (e) {
      print('Error saving bikes: $e');
    }
  }

  void _createMarkers() {
    _markers.clear();
    for (BikeModel bike in _availableBikes) {
      _markers.add(
        Marker(
          markerId: MarkerId(bike.id),
          position: bike.location,
          onTap: () => _showBikeDetails(bike),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            bike.batteryPercentage > 50
                ? BitmapDescriptor.hueGreen
                : bike.batteryPercentage > 20
                    ? BitmapDescriptor.hueOrange
                    : BitmapDescriptor.hueRed,
          ),
          infoWindow: InfoWindow(
            title: '${bike.brand} ${bike.model}',
            snippet: '₹${bike.hourlyRate}/hr • ${bike.batteryPercentage}% battery',
          ),
        ),
      );
    }
  }

  void _showBikeDetails(BikeModel bike) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.4,
        maxChildSize: 0.8,
        minChildSize: 0.2,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Bike image placeholder
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey[300],
                    ),
                    child: Icon(
                      Icons.electric_scooter,
                      size: 100,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Bike details
                  Text(
                    '${bike.brand} ${bike.model}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  Text(
                    bike.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Stats row
                  Row(
                    children: [
                      _buildStatCard(
                        'Battery',
                        '${bike.batteryPercentage}%',
                        Icons.battery_charging_full,
                        _getBatteryColor(bike.batteryPercentage),
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Range',
                        '${bike.rangeKm.toInt()} km',
                        Icons.route,
                        Colors.blue,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Top Speed',
                        '${bike.topSpeed.toInt()} km/h',
                        Icons.speed,
                        Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Pricing
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Hourly Rate',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              '₹${bike.hourlyRate.toInt()}',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Available',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Book now button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingScreen(bike: bike),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Book Now',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBatteryColor(int percentage) {
    if (percentage > 50) return Colors.green;
    if (percentage > 20) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Bikes'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadAvailableBikes,
          ),
        ],
      ),
      body: GoogleMap(
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
        },
        initialCameraPosition: const CameraPosition(
          target: _kozhikodeCenter,
          zoom: 14.0,
        ),
        markers: _markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomControlsEnabled: false,
        mapToolbarEnabled: false,
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "refresh",
            onPressed: _loadAvailableBikes,
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.refresh, color: Colors.white),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "location",
            onPressed: _moveToCurrentLocation,
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.my_location, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Future<void> _moveToCurrentLocation() async {
    try {
      LocationData locationData = await _location.getLocation();
      _mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(locationData.latitude!, locationData.longitude!),
            zoom: 16.0,
          ),
        ),
      );
    } catch (e) {
      print('Error getting location: $e');
    }
  }
}
