class UserModel{
  final String id;
  final String name;
  final String email;
  final String phone;
  final String position;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.position,
    this.photoUrl,
  });

  // Convert User object ke Map (misal untuk simpan ke DB / local storage)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'position': position,
      'photoUrl': photoUrl,
    };
  }

  // Convert Map ke User object (misal pas login / ambil data user)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      position: map['position'] ?? '',
      photoUrl: map['photoUrl'],
    );
  }
}
