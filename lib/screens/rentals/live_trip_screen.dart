import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:location/location.dart';
import 'package:lottie/lottie.dart';

import '../../models/rental_model.dart';
import '../../utils/colors.dart';
import '../../widgets/animated_counter.dart';
import '../support/emergency_screen.dart';

class LiveTripScreen extends StatefulWidget {
  final RentalModel rental;

  const LiveTripScreen({
    Key? key,
    required this.rental,
  }) : super(key: key);

  @override
  State<LiveTripScreen> createState() => _LiveTripScreenState();
}

class _LiveTripScreenState extends State<LiveTripScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _speedometerController;
  late AnimationController _batteryController;
  late AnimationController _slideController;

  late Animation<double> _pulseAnimation;
  late Animation<double> _speedometerAnimation;
  late Animation<Color?> _batteryColorAnimation;
  late Animation<Offset> _slideUpAnimation;

  gmaps.GoogleMapController? _mapController;
  final Location _location = Location();
  StreamSubscription<LocationData>? _locationSubscription;

  gmaps.LatLng? _currentLocation;
  Set<gmaps.Marker> _markers = <gmaps.Marker>{};

  Set<gmaps.Polyline> _polylines = {};
  List<gmaps.LatLng> _routePoints = [];

  double _currentSpeed = 0;
  double _averageSpeed = 25.5;
  double _distanceTraveled = 12.8;
  int _batteryLevel = 76;
  double _estimatedRange = 42.3;
  int _tripDuration = 147; // minutes
  double _co2Saved = 2.8; // kg

  bool _isMapExpanded = false;
  bool _isDashboardVisible = true;

  Timer? _dataSimulationTimer;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeLocation();
    _startDataSimulation();
  }

  void _setupAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);

    _speedometerController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _speedometerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _speedometerController, curve: Curves.easeOutCubic),
    );

    _batteryController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _batteryColorAnimation = ColorTween(begin: Colors.green, end: Colors.orange).animate(_batteryController);

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideUpAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOut),
    );
    _slideController.forward();
  }

  void _initializeLocation() async {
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

    try {
      LocationData locationData = await _location.getLocation();

      setState(() {
        _currentLocation = gmaps.LatLng(locationData.latitude!, locationData.longitude!);
        _updateMarkers();
      });

      _locationSubscription = _location.onLocationChanged.listen((locationData) {
        final gmaps.LatLng newPos = gmaps.LatLng(locationData.latitude!, locationData.longitude!);
        setState(() {
          _currentLocation = newPos;
          _routePoints.add(newPos);
          _updateMarkers();
          _updatePolylines();

          if (locationData.speed != null) {
            _currentSpeed = (locationData.speed! * 3.6).clamp(0, 50);
            _speedometerController.animateTo(_currentSpeed / 50);
          }
        });
      });
    } catch (e) {
      print('Error fetching location: $e');
      setState(() {
        _currentLocation = const gmaps.LatLng(11.2588, 75.7804); // Fallback
        _updateMarkers();
      });
    }
  }

  void _startDataSimulation() {
    _dataSimulationTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        if (_batteryLevel > 20) {
          _batteryLevel = math.max(20, _batteryLevel - math.Random().nextInt(2));
          if (_batteryLevel < 50) _batteryController.forward();
        }
        _distanceTraveled += math.Random().nextDouble() * 0.5;
        _estimatedRange = (_batteryLevel / 100) * 50;
        _tripDuration += 1;
        _co2Saved = _distanceTraveled * 0.21;
      });
    });
  }

  void _updateMarkers() {
    if (_currentLocation == null) return;

    _markers.clear();
    _markers.add(
      gmaps.Marker(
        markerId: const gmaps.MarkerId('current_location'),
        position: _currentLocation!,
        icon: gmaps.BitmapDescriptor.defaultMarkerWithHue(gmaps.BitmapDescriptor.hueGreen),
        infoWindow: const gmaps.InfoWindow(title: 'Your Location', snippet: 'Live tracking active'),
      ),
    );
  }

  void _updatePolylines() {
    if (_routePoints.length < 2) return;

    _polylines.clear();
    _polylines.add(
      gmaps.Polyline(
        polylineId: const gmaps.PolylineId('route'),
        points: _routePoints,
        color: AppColors.primary,
        width: 4,
        patterns: [gmaps.PatternItem.dash(20), gmaps.PatternItem.gap(10)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildMap(size),
          _buildLiveIndicator(),
          if (_isDashboardVisible) _buildDashboardPanel(size),
          _buildControlButtons(size),
          _buildEmergencyButton(size),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) => Transform.scale(
              scale: _pulseAnimation.value,
              child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
            ),
          ),
          const SizedBox(width: 8),
          Text('LIVE TRIP', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(_isDashboardVisible ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _isDashboardVisible = !_isDashboardVisible),
        ),
        IconButton(icon: const Icon(Icons.more_vert), onPressed: _showTripOptions),
      ],
    );
  }

  Widget _buildMap(Size size) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: _isMapExpanded ? size.height : size.height * 0.6,
      child: gmaps.GoogleMap(
        onMapCreated: (controller) {
          _mapController = controller;
          _mapController!.setMapStyle('''[
            {"elementType":"geometry","stylers":[{"color":"#212121"}]},
            {"elementType":"labels.icon","stylers":[{"visibility":"off"}]},
            {"elementType":"labels.text.fill","stylers":[{"color":"#757575"}]},
            {"elementType":"labels.text.stroke","stylers":[{"color":"#212121"}]}
          ]''');
        },
        initialCameraPosition:
            gmaps.CameraPosition(target: _currentLocation ?? const gmaps.LatLng(11.2588, 75.7804), zoom: 16),
        markers: _markers,
        polylines: _polylines,
        myLocationEnabled: true,
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
        mapToolbarEnabled: false,
        trafficEnabled: true,
      ),
    );
  }

  Widget _buildLiveIndicator() {
    return Positioned(
      top: 100,
      left: 20,
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.red.withOpacity(0.9), Colors.red.shade700.withOpacity(0.9)]),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.red.withOpacity(0.5), blurRadius: 15, spreadRadius: 2)],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              CircleAvatar(radius: 6, backgroundColor: Colors.white),
              SizedBox(width: 8),
              Text('TRACKING LIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardPanel(Size size) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SlideTransition(
        position: _slideUpAnimation,
        child: Container(
          height: size.height * 0.45,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black87, Colors.black],
            ),
          ),
          child: Column(
            children: [
              Container(margin: const EdgeInsets.only(top: 8), width: 40, height: 4, decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              _buildMainStats(),
              const SizedBox(height: 20),
              _buildSpeedometer(),
              const SizedBox(height: 20),
              _buildSecondaryStats(),
              const SizedBox(height: 20),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _buildStatCard('Distance', '${_distanceTraveled.toStringAsFixed(1)} km', Icons.route, Colors.blue, showAnimation: true),
        _buildStatCard('Battery', '$_batteryLevel%', Icons.battery_charging_full, _getBatteryColor(_batteryLevel), showAnimation: true),
        _buildStatCard('Range', '${_estimatedRange.toStringAsFixed(0)} km', Icons.location_on, Colors.green, showAnimation: true),
      ]),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color, {bool showAnimation = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.2))),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          if (showAnimation && label == 'Distance')
            AnimatedCounter(value: _distanceTraveled, suffix: ' km', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))
          else
            Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withOpacity(0.7))),
        ],
      ),
    );
  }

  Widget _buildSpeedometer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withOpacity(0.2))),
      child: Column(
        children: [
          if (!kIsWeb)
            SizedBox(
              height: 80,
              width: 80,
              child: Container(
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                child: const Icon(Icons.electric_bike, color: Colors.white, size: 40),
              ),
            )
          else
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
              child: const Icon(Icons.electric_bike, color: Colors.white, size: 40),
            ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              AnimatedBuilder(
                animation: _speedometerAnimation,
                builder: (context, child) => Text(
                  '${(_currentSpeed * _speedometerAnimation.value).toInt()}',
                  style: GoogleFonts.poppins(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              const SizedBox(width: 4),
              Text('km/h', style: GoogleFonts.poppins(fontSize: 16, color: Colors.white.withOpacity(0.7))),
            ],
          ),
          const SizedBox(height: 8),
          Text('Current Speed', style: GoogleFonts.poppins(fontSize: 14, color: Colors.white.withOpacity(0.7))),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: _currentSpeed / 50,
            backgroundColor: Colors.white.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(_getSpeedColor(_currentSpeed)),
            minHeight: 6,
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatCard('Duration', _formatDuration(_tripDuration), Icons.timer, Colors.purple),
          _buildStatCard('CO₂ Saved', '${_co2Saved.toStringAsFixed(1)} kg', Icons.eco, Colors.green),
          _buildStatCard('Avg Speed', '${_averageSpeed.toStringAsFixed(1)} km/h', Icons.speed, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: [
        Expanded(child: _buildActionButton('Pause Trip', Icons.pause, Colors.orange, () => _showPauseDialog())),
        const SizedBox(width: 16),
        Expanded(child: _buildActionButton('End Trip', Icons.stop, Colors.red, () => _showEndDialog())),
      ]),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return Container(
      height: 44,
      decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withOpacity(0.5))),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        icon: Icon(icon, color: color, size: 18),
        label: Text(label, style: GoogleFonts.poppins(color: color, fontWeight: FontWeight.w600, fontSize: 14)),
      ),
    );
  }


  Widget _buildControlButtons(Size size) {
    return Positioned(
      right: 20,
      top: size.height * 0.3,
      child: Column(
        children: [
          FloatingActionButton.small(
            heroTag: 'center_location',
            onPressed: _centerOnLocation,
            backgroundColor: Colors.white.withOpacity(0.9),
            child: const Icon(Icons.my_location, color: Colors.black),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.small(
            heroTag: 'toggle',
            onPressed: () => setState(() => _isMapExpanded = !_isMapExpanded),
            backgroundColor: Colors.white.withOpacity(0.9),
            child: Icon(_isMapExpanded ? Icons.fullscreen_exit : Icons.fullscreen, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyButton(Size size) {
    return Positioned(
      left: 20,
      top: size.height * 0.3,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.red, Colors.red.shade700]),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.red.withOpacity(0.5), blurRadius: 10, spreadRadius: 2)],
        ),
        child: FloatingActionButton.small(
          heroTag: 'emergency',
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyScreen())),
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.warning, color: Colors.white),
        ),
      ),
    );
  }

  void _showPauseDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black87,
        title: Text('Pause Trip', style: GoogleFonts.poppins(color: Colors.white)),
        content: Text('Are you sure you want to pause the trip? The bike will remain locked.', style: GoogleFonts.poppins(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.grey))),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Pause logic
            },
            child: Text('Pause', style: GoogleFonts.poppins(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  void _showEndDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black87,
        title: Text('End Trip', style: GoogleFonts.poppins(color: Colors.white)),
        content: Text('Are you sure you want to end the trip?', style: GoogleFonts.poppins(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.grey))),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: End logic
            },
            child: Text('End', style: GoogleFonts.poppins(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showTripOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.share, color: Colors.white),
              title: const Text('Share Location', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Share location logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.navigation, color: Colors.white),
              title: const Text('Open in Maps', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Open external maps logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.report, color: Colors.orange),
              title: const Text('Report Issue', style: TextStyle(color: Colors.orange)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Report issue logic
              },
            ),
          ],
        ),
      ),
    );
  }

  void _centerOnLocation() {
    if (_currentLocation != null && _mapController != null) {
      _mapController!.animateCamera(
        gmaps.CameraUpdate.newCameraPosition(gmaps.CameraPosition(target: _currentLocation!, zoom: 16)),
      );
    }
  }

  Color _getBatteryColor(int percent) {
    if (percent > 70) return Colors.green;
    if (percent > 30) return Colors.orange;
    return Colors.red;
  }

  Color _getSpeedColor(double speed) {
    if (speed > 40) return Colors.red;
    if (speed > 25) return Colors.orange;
    return Colors.green;
  }

  String _formatDuration(int mins) {
    final h = mins ~/ 60;
    final m = mins % 60;
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _speedometerController.dispose();
    _batteryController.dispose();
    _slideController.dispose();
    _locationSubscription?.cancel();
    _dataSimulationTimer?.cancel();
    super.dispose();
  }
}
