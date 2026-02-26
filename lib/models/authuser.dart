class AuthUser {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;

  AuthUser({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
  });

  factory AuthUser.fromMap(Map<String, dynamic> map) {
    return AuthUser(
      id: map['id']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      photoUrl: map['picture']?.toString(),
    );
  }
}