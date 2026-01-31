import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../models/rental_model.dart';
import '../../utils/colors.dart';
import '../../widgets/rental_timeline_tile.dart';
import 'rental_details_screen.dart';
import 'live_trip_screen.dart';

class MyRentalsScreen extends StatefulWidget {
  const MyRentalsScreen({Key? key}) : super(key: key);

  @override
  State<MyRentalsScreen> createState() => _MyRentalsScreenState();
}

class _MyRentalsScreenState extends State<MyRentalsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Sample rental data (In real app, this would come from Firestore)
  final List<RentalModel> _activeRentals = [
    RentalModel(
      id: 'FJR1694616840000',
      bikeModel: 'Ather 450X Pro',
      bikeBrand: 'Ather',
      bikeImageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=500',
      startDate: DateTime.now().subtract(const Duration(hours: 2)),
      endDate: DateTime.now().add(const Duration(hours: 3)),
      pickupLocation: 'Kozhikode Beach',
      dropLocation: 'Lulu Mall Kozhikode',
      totalCost: 275.0,
      status: RentalStatus.active,
      duration: 5,
      batteryStart: 98,
      batteryCurrent: 76,
      distanceTraveled: 24.5,
      estimatedRange: 42.3,
    ),
  ];

  final List<RentalModel> _completedRentals = [
    RentalModel(
      id: 'FJR1694530440000',
      bikeModel: 'TVS iQube Electric',
      bikeBrand: 'TVS',
      bikeImageUrl: 'https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=500',
      startDate: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
      endDate: DateTime.now().subtract(const Duration(days: 2)),
      pickupLocation: 'Calicut University',
      dropLocation: 'SM Street',
      totalCost: 160.0,
      status: RentalStatus.completed,
      duration: 3,
      batteryStart: 85,
      batteryCurrent: 62,
      distanceTraveled: 18.2,
      rating: 5,
    ),
    RentalModel(
      id: 'FJR1694444040000',
      bikeModel: 'Bajaj Chetak Premium',
      bikeBrand: 'Bajaj',
      bikeImageUrl: 'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=500',
      startDate: DateTime.now().subtract(const Duration(days: 7, hours: 4)),
      endDate: DateTime.now().subtract(const Duration(days: 7, hours: 2)),
      pickupLocation: 'Kozhikode Railway Station',
      dropLocation: 'Beypore Beach',
      totalCost: 90.0,
      status: RentalStatus.completed,
      duration: 2,
      batteryStart: 92,
      batteryCurrent: 78,
      distanceTraveled: 15.8,
      rating: 4,
    ),
  ];

  final List<RentalModel> _cancelledRentals = [
    RentalModel(
      id: 'FJR1694357640000',
      bikeModel: 'Hero Electric Optima',
      bikeBrand: 'Hero',
      bikeImageUrl: 'https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=500',
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      endDate: DateTime.now().subtract(const Duration(days: 10)),
      pickupLocation: 'Mananchira Square',
      dropLocation: 'Tali Temple',
      totalCost: 70.0,
      status: RentalStatus.cancelled,
      duration: 2,
      batteryStart: 100,
      cancellationReason: 'Emergency came up',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _setupControllers();
  }

  void _setupControllers() {
    _tabController = TabController(length: 3, vsync: this);
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final isWeb = kIsWeb;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'My Rentals',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          labelStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          unselectedLabelStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.normal,
            fontSize: 14,
          ),
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.electric_bike, size: 18),
                  const SizedBox(width: 4),
                  Text('Active'),
                  if (_activeRentals.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${_activeRentals.length}',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, size: 18),
                  SizedBox(width: 4),
                  Text('Completed'),
                ],
              ),
            ),
            const Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cancel, size: 18),
                  SizedBox(width: 4),
                  Text('Cancelled'),
                ],
              ),
            ),
          ],
        ),
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildActiveRentalsTab(),
                  _buildCompletedRentalsTab(),
                  _buildCancelledRentalsTab(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActiveRentalsTab() {
    if (_activeRentals.isEmpty) {
      return _buildEmptyState(
        icon: Icons.electric_bike_outlined,
        title: 'No Active Rentals',
        subtitle: 'Your active trips will appear here',
        actionText: 'Find Bikes',
        onAction: () {
          Navigator.pop(context);
          // Navigate to bike map
        },
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _activeRentals.length,
      itemBuilder: (context, index) {
        final rental = _activeRentals[index];
        return _buildActiveRentalCard(rental);
      },
    );
  }

  Widget _buildActiveRentalCard(RentalModel rental) {
    final progress = _calculateProgress(rental);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          // Header with live indicator
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Live indicator
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'LIVE',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                // Trip ID
                Text(
                  rental.id,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Bike info and progress
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                // Bike image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    rental.bikeImageUrl,
                    width: 80,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.electric_bike),
                      );
                    },
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Bike details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${rental.bikeBrand} ${rental.bikeModel}',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      
                      const SizedBox(height: 4),
                      
                      Text(
                        'Started ${_formatTime(rental.startDate)}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      
                      const SizedBox(height: 8),
                      
                      // Progress bar
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Trip Progress',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '${(progress * 100).toInt()}%',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Colors.grey.shade300,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primary,
                            ),
                            minHeight: 6,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Trip stats
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _buildStatItem(
                  'Distance',
                  '${rental.distanceTraveled?.toStringAsFixed(1) ?? '0'} km',
                  Icons.route,
                  Colors.blue,
                ),
                _buildStatDivider(),
                _buildStatItem(
                  'Battery',
                  '${rental.batteryCurrent ?? rental.batteryStart}%',
                  Icons.battery_charging_full,
                  _getBatteryColor(rental.batteryCurrent ?? rental.batteryStart),
                ),
                _buildStatDivider(),
                _buildStatItem(
                  'Range Left',
                  '${rental.estimatedRange?.toStringAsFixed(0) ?? '0'} km',
                  Icons.location_on,
                  Colors.green,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Action buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RentalDetailsScreen(rental: rental),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: const Icon(Icons.info_outline, color: AppColors.primary, size: 18),
                    label: Text(
                      'Details',
                      style: GoogleFonts.poppins(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(width: 12),
                
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LiveTripScreen(rental: rental),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.navigation, color: Colors.white, size: 18),
                      label: Text(
                        'Track Live',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildCompletedRentalsTab() {
    if (_completedRentals.isEmpty) {
      return _buildEmptyState(
        icon: Icons.history,
        title: 'No Completed Trips',
        subtitle: 'Your completed rentals will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _completedRentals.length,
      itemBuilder: (context, index) {
        final rental = _completedRentals[index];
        return _buildRentalHistoryCard(rental);
      },
    );
  }

  Widget _buildCancelledRentalsTab() {
    if (_cancelledRentals.isEmpty) {
      return _buildEmptyState(
        icon: Icons.cancel_outlined,
        title: 'No Cancelled Trips',
        subtitle: 'Your cancelled rentals will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _cancelledRentals.length,
      itemBuilder: (context, index) {
        final rental = _cancelledRentals[index];
        return _buildRentalHistoryCard(rental);
      },
    );
  }

  Widget _buildRentalHistoryCard(RentalModel rental) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _getStatusColor(rental.status).withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(rental.status),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    rental.status.toString().split('.').last.toUpperCase(),
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
                const Spacer(),
                
                Text(
                  DateFormat('MMM d, yyyy').format(rental.startDate),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Bike info
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        rental.bikeImageUrl,
                        width: 60,
                        height: 45,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 60,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.electric_bike, size: 20),
                          );
                        },
                      ),
                    ),
                    
                    const SizedBox(width: 12),
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${rental.bikeBrand} ${rental.bikeModel}',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${rental.duration}h • ${rental.distanceTraveled?.toStringAsFixed(1) ?? '0'} km',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Cost and rating
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${rental.totalCost.toInt()}',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        if (rental.rating != null) ...[
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${rental.rating}',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Route timeline
                RentalTimelineTile(
                  startLocation: rental.pickupLocation,
                  endLocation: rental.dropLocation,
                  startTime: DateFormat('h:mm a').format(rental.startDate),
                  endTime: DateFormat('h:mm a').format(rental.endDate),
                ),
                
                if (rental.status == RentalStatus.cancelled) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.red.shade600, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Reason: ${rental.cancellationReason ?? 'Not specified'}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
    String? actionText,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 64,
                color: Colors.grey.shade400,
              ),
            ),
            
            const SizedBox(height: 24),
            
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 8),
            
            Text(
              subtitle,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: Text(
                  actionText,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey.shade300,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  // Helper methods
  double _calculateProgress(RentalModel rental) {
    final now = DateTime.now();
    final totalDuration = rental.endDate.difference(rental.startDate).inMinutes;
    final elapsed = now.difference(rental.startDate).inMinutes;
    
    if (elapsed <= 0) return 0.0;
    if (elapsed >= totalDuration) return 1.0;
    
    return elapsed / totalDuration;
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  Color _getStatusColor(RentalStatus status) {
    switch (status) {
      case RentalStatus.active:
        return Colors.green;
      case RentalStatus.completed:
        return Colors.blue;
      case RentalStatus.cancelled:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getBatteryColor(int percentage) {
    if (percentage > 70) return Colors.green;
    if (percentage > 30) return Colors.orange;
    return Colors.red;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    super.dispose();
  }
}
