enum RentalStatus {
  active,
  completed,
  cancelled,
  upcoming,
}

class RentalModel {
  final String id;
  final String bikeModel;
  final String bikeBrand;
  final String bikeImageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String pickupLocation;
  final String dropLocation;
  final double totalCost;
  final RentalStatus status;
  final int duration; // in hours
  final int batteryStart;
  final int? batteryCurrent;
  final double? distanceTraveled;
  final double? estimatedRange;
  final int? rating;
  final String? cancellationReason;
  final String? feedback;

  RentalModel({
    required this.id,
    required this.bikeModel,
    required this.bikeBrand,
    required this.bikeImageUrl,
    required this.startDate,
    required this.endDate,
    required this.pickupLocation,
    required this.dropLocation,
    required this.totalCost,
    required this.status,
    required this.duration,
    required this.batteryStart,
    this.batteryCurrent,
    this.distanceTraveled,
    this.estimatedRange,
    this.rating,
    this.cancellationReason,
    this.feedback,
  });

  String get bikeFullName => '$bikeBrand $bikeModel';

  String get formattedStartDate => _formatDate(startDate);
  String get formattedEndDate => _formatDate(endDate);

  String get formattedDuration {
    final hours = duration;
    if (hours < 24) return '$hours hours';
    final days = hours ~/ 24;
    final remainingHours = hours % 24;
    return remainingHours > 0 ? '$days days $remainingHours hours' : '$days days';
  }

  static String _formatDate(DateTime date) {
    // You may import intl package for better formatting, or use this simple format:
    return '${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  factory RentalModel.fromMap(Map<String, dynamic> map) {
    return RentalModel(
      id: map['id'] ?? '',
      bikeModel: map['bikeModel'] ?? '',
      bikeBrand: map['bikeBrand'] ?? '',
      bikeImageUrl: map['bikeImageUrl'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      pickupLocation: map['pickupLocation'] ?? '',
      dropLocation: map['dropLocation'] ?? '',
      totalCost: (map['totalCost'] ?? 0).toDouble(),
      status: RentalStatus.values.firstWhere(
        (e) => e.toString() == map['status'],
        orElse: () => RentalStatus.completed,
      ),
      duration: map['duration'] ?? 0,
      batteryStart: map['batteryStart'] ?? 0,
      batteryCurrent: map['batteryCurrent'],
      distanceTraveled: (map['distanceTraveled'] ?? 0)?.toDouble(),
      estimatedRange: (map['estimatedRange'] ?? 0)?.toDouble(),
      rating: map['rating'],
      cancellationReason: map['cancellationReason'],
      feedback: map['feedback'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bikeModel': bikeModel,
      'bikeBrand': bikeBrand,
      'bikeImageUrl': bikeImageUrl,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'pickupLocation': pickupLocation,
      'dropLocation': dropLocation,
      'totalCost': totalCost,
      'status': status.toString(),
      'duration': duration,
      'batteryStart': batteryStart,
      'batteryCurrent': batteryCurrent,
      'distanceTraveled': distanceTraveled,
      'estimatedRange': estimatedRange,
      'rating': rating,
      'cancellationReason': cancellationReason,
      'feedback': feedback,
    };
  }

  RentalModel copyWith({
    String? id,
    String? bikeModel,
    String? bikeBrand,
    String? bikeImageUrl,
    DateTime? startDate,
    DateTime? endDate,
    String? pickupLocation,
    String? dropLocation,
    double? totalCost,
    RentalStatus? status,
    int? duration,
    int? batteryStart,
    int? batteryCurrent,
    double? distanceTraveled,
    double? estimatedRange,
    int? rating,
    String? cancellationReason,
    String? feedback,
  }) {
    return RentalModel(
      id: id ?? this.id,
      bikeModel: bikeModel ?? this.bikeModel,
      bikeBrand: bikeBrand ?? this.bikeBrand,
      bikeImageUrl: bikeImageUrl ?? this.bikeImageUrl,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropLocation: dropLocation ?? this.dropLocation,
      totalCost: totalCost ?? this.totalCost,
      status: status ?? this.status,
      duration: duration ?? this.duration,
      batteryStart: batteryStart ?? this.batteryStart,
      batteryCurrent: batteryCurrent ?? this.batteryCurrent,
      distanceTraveled: distanceTraveled ?? this.distanceTraveled,
      estimatedRange: estimatedRange ?? this.estimatedRange,
      rating: rating ?? this.rating,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      feedback: feedback ?? this.feedback,
    );
  }
}
