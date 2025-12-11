class UserModel {
  final String uuid;
  final String? name;
  final String username;
  final String? birthplace;
  final String? birthday;
  final String? education;
  final String? email;
  final String? emailVerifiedAt;
  final String createdAt;
  final String? updatedAt;

  UserModel({
    required this.uuid,
    required this.name,
    required this.username,
    this.birthplace,
    this.birthday,
    this.education,
    this.email,
    this.emailVerifiedAt,
    required this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['uuid'] ?? '',
      name: json['name'],
      username: json['username'] ?? '',
      birthplace: json['birthplace'],
      birthday: json['birthday'],
      education: json['education'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'name': name,
      'username': username,
      'birthplace': birthplace,
      'birthday': birthday,
      'education': education,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}