class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String role;
  final String? address;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    required this.role,
    this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'role': role,
      'address': address,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String?,
      role: map['role'] as String,
      address: map['address'] as String?,
    );
  }
}
