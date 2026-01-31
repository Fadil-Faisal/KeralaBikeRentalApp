import '../models/bike_models.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:math';

class BikeService {
  // Kozhikode area only — example locations
  static List<String> getKozhikodeLocations() => [
        'All Areas',
        'Beach Road',
        'Mavoor Road',
        'Palayam',
        'Hilite City',
        'Medical College'
      ];

  // Map by company for EVM-style horizontal grouping
  static Map<String, List<BikeModel>> getScootersByCompany() => {
        'Ather': [
          BikeModel(
            id: '1',
            model: 'Ather 450X Pro',
            brand: 'Ather',
            batteryPercentage: 95,
            rangeKm: 120.0,
            hourlyRate: 60.0,
            location: const LatLng(11.2588, 75.7804), // Beach Road, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
            description: 'Premium electric scooter with advanced features',
            topSpeed: 90.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 5)), // Added createdAt
          ),
          BikeModel(
            id: 'ather2',
            model: 'Ather 450 Plus',
            brand: 'Ather',
            batteryPercentage: 88,
            rangeKm: 85.0,
            hourlyRate: 55.0,
            location: const LatLng(11.2489, 75.7733), // Mavoor Road, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=400',
            description: 'Reliable electric scooter with touch display',
            topSpeed: 80.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 3)), // Added createdAt
          ),
          BikeModel(
            id: 'ather3',
            model: 'Ather 450 Dart',
            brand: 'Ather',
            batteryPercentage: 92,
            rangeKm: 110.0,
            hourlyRate: 58.0,
            location: const LatLng(11.2588, 75.7694), // Palayam, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1611876122639-9a6abd1cb6ca?w=400',
            description: 'Fast charging electric scooter with smart connectivity',
            topSpeed: 85.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 2)), // Added createdAt
          ),
          BikeModel(
            id: 'ather4',
            model: 'Ather 450 Lite',
            brand: 'Ather',
            batteryPercentage: 85,
            rangeKm: 90.0,
            hourlyRate: 53.0,
            location: const LatLng(11.2639, 75.7831), // Mananchira, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1614176514606-f781f747de7c?w=400',
            description: 'Lightweight electric scooter with smart dashboard',
            topSpeed: 75.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 1)), // Added createdAt
          ),
          BikeModel(
            id: 'ather5',
            model: 'Ather 350X',
            brand: 'Ather',
            batteryPercentage: 78,
            rangeKm: 75.0,
            hourlyRate: 47.0,
            location: const LatLng(11.2326, 75.8066), // Hilite City, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1590608897129-d9a13ef6e749?w=400',
            description: 'Digital dashboard electric scooter with good range',
            topSpeed: 70.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 12)), // Added createdAt
          ),
          BikeModel(
            id: 'ather6',
            model: 'Ather 300X',
            brand: 'Ather',
            batteryPercentage: 75,
            rangeKm: 65.0,
            hourlyRate: 45.0,
            location: const LatLng(11.2754, 75.7849), // Vellimadukunnu, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1533690571445-9e9bea9aad93?w=400',
            description: 'Compact electric scooter with eco mode',
            topSpeed: 65.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 6)), // Added createdAt
          ),
        ],
        'OLA': [
          BikeModel(
            id: '2',
            model: 'OLA S1 PRO',
            brand: 'OLA',
            batteryPercentage: 96,
            rangeKm: 120.0,
            hourlyRate: 60.0,
            location: const LatLng(11.2588, 75.7804), // Beach Road, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
            description: 'High performance OLA electric scooter with smart features',
            topSpeed: 95.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 4)), // Added createdAt
          ),
          BikeModel(
            id: 'ola2',
            model: 'OLA S1 Air',
            brand: 'OLA',
            batteryPercentage: 82,
            rangeKm: 95.0,
            hourlyRate: 50.0,
            location: const LatLng(11.2502, 75.7652), // Kuttichira, Kozhikode
            isAvailable: false,
            imageUrl: 'https://images.unsplash.com/photo-1472771036617-35b5f250be10?w=400',
            description: 'OLA electric scooter with large battery and smart features',
            topSpeed: 85.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 6)), // Added createdAt
          ),
          BikeModel(
            id: 'ola3',
            model: 'OLA S1',
            brand: 'OLA',
            batteryPercentage: 89,
            rangeKm: 100.0,
            hourlyRate: 48.0,
            location: const LatLng(11.2489, 75.7733), // Mavoor Road, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1614176514606-f781f747de7c?w=400',
            description: 'Standard OLA electric scooter with good performance',
            topSpeed: 75.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 18)), // Added createdAt
          ),
        ],
        'TVS IQUBE': [
          BikeModel(
            id: '3',
            model: 'TVS iQube Electric',
            brand: 'TVS',
            batteryPercentage: 89,
            rangeKm: 100.0,
            hourlyRate: 55.0,
            location: const LatLng(11.2588, 75.7804), // Beach Road, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
            description: 'TVS electric scooter with reliable performance',
            topSpeed: 78.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 7)), // Added createdAt
          ),
          BikeModel(
            id: 'tvs2',
            model: 'TVS iQube ST',
            brand: 'TVS',
            batteryPercentage: 87,
            rangeKm: 85.0,
            hourlyRate: 52.0,
            location: const LatLng(11.2502, 75.7652), // Kuttichira, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1472771036617-35b5f250be10?w=400',
            description: 'TVS electric scooter with bluetooth connectivity',
            topSpeed: 75.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 8)), // Added createdAt
          ),
          BikeModel(
            id: 'tvs3',
            model: 'TVS iQube S',
            brand: 'TVS',
            batteryPercentage: 83,
            rangeKm: 75.0,
            hourlyRate: 48.0,
            location: const LatLng(11.2419, 75.7803), // Medical College, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=400',
            description: 'Compact TVS electric scooter for city rides',
            topSpeed: 70.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 4)), // Added createdAt
          ),
        ],
        'Bajaj': [
          BikeModel(
            id: 'bajaj1',
            model: 'Bajaj Chetak Premium',
            brand: 'Bajaj',
            batteryPercentage: 91,
            rangeKm: 95.0,
            hourlyRate: 54.0,
            location: const LatLng(11.2588, 75.7694), // Palayam, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=400',
            description: 'Classic design meets modern electric technology',
            topSpeed: 70.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 8)), // Added createdAt
          ),
          BikeModel(
            id: 'bajaj2',
            model: 'Bajaj Chetak',
            brand: 'Bajaj',
            batteryPercentage: 86,
            rangeKm: 85.0,
            hourlyRate: 50.0,
            location: const LatLng(11.2639, 75.7831), // Mananchira, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1531347592622-dfe8c4e226d5?w=400',
            description: 'Reliable Bajaj electric scooter with vintage appeal',
            topSpeed: 65.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 14)), // Added createdAt
          ),
        ],
        'Hero': [
          BikeModel(
            id: 'hero1',
            model: 'Hero Electric Optima',
            brand: 'Hero',
            batteryPercentage: 78,
            rangeKm: 82.0,
            hourlyRate: 42.0,
            location: const LatLng(11.2326, 75.8066), // Hilite City, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=500',
            description: 'Perfect for city commuting with detachable battery',
            topSpeed: 45.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(days: 10)), // Added createdAt
          ),
          BikeModel(
            id: 'hero2',
            model: 'Hero Electric Photon',
            brand: 'Hero',
            batteryPercentage: 81,
            rangeKm: 68.0,
            hourlyRate: 38.0,
            location: const LatLng(11.2754, 75.7849), // Vellimadukunnu, Kozhikode
            isAvailable: true,
            imageUrl: 'https://images.unsplash.com/photo-1520110058582-318f2c0d11b0?w=400',
            description: 'Affordable Hero electric scooter for daily use',
            topSpeed: 42.0,
            district: 'Kozhikode',
            createdAt: DateTime.now().subtract(const Duration(hours: 2)), // Added createdAt
          ),
        ],
      };

  // Helper methods for filtering bikes
  static List<BikeModel> getAllBikes() {
    List<BikeModel> allBikes = [];
    getScootersByCompany().forEach((company, bikes) {
      allBikes.addAll(bikes);
    });
    return allBikes;
  }

  static List<BikeModel> getAvailableBikes() {
    return getAllBikes().where((bike) => bike.isAvailable).toList();
  }

  static List<BikeModel> getBikesByBrand(String brand) {
    return getAllBikes().where((bike) => bike.brand.toLowerCase() == brand.toLowerCase()).toList();
  }

  static List<BikeModel> getBikesInPriceRange(double minRate, double maxRate) {
    return getAllBikes().where((bike) => bike.hourlyRate >= minRate && bike.hourlyRate <= maxRate).toList();
  }

  static BikeModel? getBikeById(String id) {
    try {
      return getAllBikes().firstWhere((bike) => bike.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get bikes near a specific location (within radius in km)
  static List<BikeModel> getBikesNearLocation(LatLng targetLocation, double radiusKm) {
    return getAllBikes().where((bike) {
      double distance = _calculateDistance(targetLocation, bike.location);
      return distance <= radiusKm;
    }).toList();
  }

  // Fixed helper method to calculate distance between two coordinates
  static double _calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371; // Earth's radius in kilometers
    
    double lat1Rad = point1.latitude * (pi / 180);
    double lat2Rad = point2.latitude * (pi / 180);
    double deltaLat = (point2.latitude - point1.latitude) * (pi / 180);
    double deltaLng = (point2.longitude - point1.longitude) * (pi / 180);

    double a = sin(deltaLat / 2) * sin(deltaLat / 2) +
               cos(lat1Rad) * cos(lat2Rad) *
               sin(deltaLng / 2) * sin(deltaLng / 2);
    
    double c = 2 * asin(sqrt(a));
    
    return earthRadius * c;
  }

  // Get popular bikes (high rating and high availability)
  static List<BikeModel> getPopularBikes() {
    return getAllBikes()
        .where((bike) => bike.batteryPercentage > 80 && bike.isAvailable)
        .take(6)
        .toList();
  }

  // Get featured bikes for carousel
  static List<BikeModel> getFeaturedBikes() {
    return [
      getBikeById('1')!, // Ather 450X Pro
      getBikeById('2')!, // OLA S1 PRO  
      getBikeById('3')!, // TVS iQube Electric
      getBikeById('bajaj1')!, // Bajaj Chetak Premium
    ];
  }

  // Additional helper methods using createdAt
  
  // Get newest bikes (sorted by createdAt)
  static List<BikeModel> getNewestBikes({int limit = 5}) {
    List<BikeModel> allBikes = getAllBikes();
    allBikes.sort((a, b) => b.createdAt.compareTo(a.createdAt)); // Sort by newest first
    return allBikes.take(limit).toList();
  }

  // Get bikes created in the last N days
  static List<BikeModel> getRecentlyAddedBikes(int days) {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    return getAllBikes()
        .where((bike) => bike.createdAt.isAfter(cutoffDate))
        .toList();
  }

  // Get bikes created on a specific date
  static List<BikeModel> getBikesCreatedOnDate(DateTime date) {
    return getAllBikes().where((bike) {
      return bike.createdAt.year == date.year &&
             bike.createdAt.month == date.month &&
             bike.createdAt.day == date.day;
    }).toList();
  }
}
