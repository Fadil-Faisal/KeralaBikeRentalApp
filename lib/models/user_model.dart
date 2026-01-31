class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String? mobile;
  final DateTime? dateOfBirth;
  final String? address;
  final String? aadhaarImageUrl;
  final String? licenseImageUrl;
  final String? profileImageUrl;
  final bool isVerified;
  final DateTime createdAt;
  final String? password;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    this.mobile,
    this.dateOfBirth,
    this.address,
    this.aadhaarImageUrl,
    this.licenseImageUrl,
    this.profileImageUrl,
    required this.isVerified,
    required this.createdAt,
    this.password,
  });

  // Factory method to create UserModel from Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      mobile: map['mobile'],
      dateOfBirth: map['dateOfBirth'] != null ? DateTime.tryParse(map['dateOfBirth']) : null,
      address: map['address'],
      aadhaarImageUrl: map['aadhaarImageUrl'],
      licenseImageUrl: map['licenseImageUrl'],
      profileImageUrl: map['profileImageUrl'],
      isVerified: map['isVerified'] ?? false,
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      password: map['password'],
    );
  }

  // Convert UserModel to Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'mobile': mobile,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'address': address,
      'aadhaarImageUrl': aadhaarImageUrl,
      'licenseImageUrl': licenseImageUrl,
      'profileImageUrl': profileImageUrl,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
      'password': password,
    };
  }

  // Create a copy of UserModel with updated fields
  UserModel copyWith({
    String? uid,
    String? fullName,
    String? email,
    String? mobile,
    DateTime? dateOfBirth,
    String? address,
    String? aadhaarImageUrl,
    String? licenseImageUrl,
    String? profileImageUrl,
    bool? isVerified,
    DateTime? createdAt,
    String? password,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      aadhaarImageUrl: aadhaarImageUrl ?? this.aadhaarImageUrl,
      licenseImageUrl: licenseImageUrl ?? this.licenseImageUrl,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      password: password ?? this.password,
    );
  }

  // Create a secure copy without password
  UserModel withoutPassword() {
    return UserModel(
      uid: uid,
      fullName: fullName,
      email: email,
      mobile: mobile,
      dateOfBirth: dateOfBirth,
      address: address,
      aadhaarImageUrl: aadhaarImageUrl,
      licenseImageUrl: licenseImageUrl,
      profileImageUrl: profileImageUrl,
      isVerified: isVerified,
      createdAt: createdAt,
      password: null,
    );
  }

  @override
  String toString() {
    return 'UserModel(uid: $uid, fullName: $fullName, email: $email, mobile: $mobile, isVerified: $isVerified)';
  }
}
