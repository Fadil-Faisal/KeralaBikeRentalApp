import 'package:google_maps_flutter/google_maps_flutter.dart';

class BikeModel {
  final String id;
  final String model;
  final String brand;
  final int batteryPercentage;
  final double rangeKm;
  final double hourlyRate;
  final LatLng location;
  final bool isAvailable;
  final String imageUrl;
  final String description;
  final double topSpeed;
  final String district;
  final DateTime createdAt;

  BikeModel({
    required this.id,
    required this.model,
    required this.brand,
    required this.batteryPercentage,
    required this.rangeKm,
    required this.hourlyRate,
    required this.location,
    required this.isAvailable,
    required this.imageUrl,
    required this.description,
    required this.topSpeed,
    required this.district,
    required this.createdAt,
  });

  factory BikeModel.fromMap(Map<String, dynamic> map) {
    return BikeModel(
      id: map['id'] ?? '',
      model: map['model'] ?? '',
      brand: map['brand'] ?? '',
      batteryPercentage: map['batteryPercentage'] ?? 0,
      rangeKm: (map['rangeKm'] ?? 0.0).toDouble(),
      hourlyRate: (map['hourlyRate'] ?? 0.0).toDouble(),
      location: LatLng(
        (map['latitude'] ?? 0.0).toDouble(),
        (map['longitude'] ?? 0.0).toDouble()
      ),
      isAvailable: map['isAvailable'] ?? true,
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      topSpeed: (map['topSpeed'] ?? 0.0).toDouble(),
      district: map['district'] ?? 'Kozhikode',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'model': model,
      'brand': brand,
      'batteryPercentage': batteryPercentage,
      'rangeKm': rangeKm,
      'hourlyRate': hourlyRate,
      'latitude': location.latitude,
      'longitude': location.longitude,
      'isAvailable': isAvailable,
      'imageUrl': imageUrl,
      'description': description,
      'topSpeed': topSpeed,
      'district': district,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create a copy of BikeModel with updated fields
  BikeModel copyWith({
    String? id,
    String? model,
    String? brand,
    int? batteryPercentage,
    double? rangeKm,
    double? hourlyRate,
    LatLng? location,
    bool? isAvailable,
    String? imageUrl,
    String? description,
    double? topSpeed,
    String? district,
    DateTime? createdAt,
  }) {
    return BikeModel(
      id: id ?? this.id,
      model: model ?? this.model,
      brand: brand ?? this.brand,
      batteryPercentage: batteryPercentage ?? this.batteryPercentage,
      rangeKm: rangeKm ?? this.rangeKm,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      location: location ?? this.location,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      topSpeed: topSpeed ?? this.topSpeed,
      district: district ?? this.district,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Get formatted date string
  String get formattedCreatedDate {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }

  // Get formatted time string
  String get formattedCreatedTime {
    final hour = createdAt.hour > 12 ? createdAt.hour - 12 : createdAt.hour;
    final amPm = createdAt.hour >= 12 ? 'PM' : 'AM';
    return '${hour == 0 ? 12 : hour}:${createdAt.minute.toString().padLeft(2, '0')} $amPm';
  }

  // Get how long ago the bike was created
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  @override
  String toString() {
    return 'BikeModel(id: $id, brand: $brand, model: $model, district: $district, isAvailable: $isAvailable, createdAt: $createdAt)';
  }
}
