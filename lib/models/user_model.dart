class UserModel {
  final dynamic id;
  final String? email;
  final String? phone;
  final String? username;
  final String? role;
  final bool isVerified;
  final String? firstName;
  final String? lastName;
  final String? companyName;
  final String? avatarUrl;
  final String? bio;
  final dynamic age;
  final String? profession;
  final String? location;
  final String? status;

  UserModel({
    this.id,
    this.email,
    this.phone,
    this.username,
    this.role,
    this.isVerified = false,
    this.firstName,
    this.lastName,
    this.companyName,
    this.avatarUrl,
    this.bio,
    this.age,
    this.profession,
    this.location,
    this.status,
  });

  String get displayName {
    if (firstName != null && firstName!.isNotEmpty) {
      if (lastName != null && lastName!.isNotEmpty) {
        return '$firstName $lastName';
      }
      return firstName!;
    }
    if (username != null && username!.isNotEmpty) {
      return username!;
    }
    if (email != null && email!.isNotEmpty) {
      return email!.split('@').first;
    }
    if (phone != null && phone!.isNotEmpty) {
      return phone!;
    }
    return 'User';
  }

  bool get isSeller =>
      role?.toLowerCase() == 'seller' || role?.toLowerCase() == 'admin';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['user_id'],
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      username: json['username']?.toString(),
      role: json['role']?.toString(),
      isVerified: json['is_verified'] == true,
      firstName: json['first_name']?.toString(),
      lastName: json['last_name']?.toString(),
      companyName: json['company_name']?.toString(),
      avatarUrl: json['avatar_url']?.toString(),
      bio: json['bio']?.toString(),
      age: json['age'],
      profession: json['profession']?.toString(),
      location: json['location']?.toString(),
      status: json['status']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'username': username,
      'role': role,
      'is_verified': isVerified,
      'first_name': firstName,
      'last_name': lastName,
      'company_name': companyName,
      'avatar_url': avatarUrl,
      'bio': bio,
      'age': age,
      'profession': profession,
      'location': location,
      'status': status,
    };
  }

  UserModel copyWith({
    dynamic id,
    String? email,
    String? phone,
    String? username,
    String? role,
    bool? isVerified,
    String? firstName,
    String? lastName,
    String? companyName,
    String? avatarUrl,
    String? bio,
    dynamic age,
    String? profession,
    String? location,
    String? status,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      companyName: companyName ?? this.companyName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      age: age ?? this.age,
      profession: profession ?? this.profession,
      location: location ?? this.location,
      status: status ?? this.status,
    );
  }
}
