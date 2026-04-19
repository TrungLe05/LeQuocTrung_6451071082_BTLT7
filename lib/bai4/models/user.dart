class User {
  final String id;
  String name;
  String email;
  String phone;
  String avatar;
  String bio;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatar,
    required this.bio,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'bio': bio,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    final id = map['id']?.toString() ?? '';
    return User(
      id: id,
      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      phone: map['phone']?.toString() ?? '',
      avatar: map['avatar']?.toString().isNotEmpty == true
          ? map['avatar'].toString()
          : 'https://i.pravatar.cc/150?img=$id',
      // Dùng website làm bio nếu không có trường bio
      bio: map['bio']?.toString() ??
          map['website']?.toString() ??
          '',
    );
  }
}
