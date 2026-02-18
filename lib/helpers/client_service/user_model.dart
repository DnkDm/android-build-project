class UserModel {
  final int id;
  final String name;
  final String password;
  final String? avatarPath;

  UserModel({
    required this.id,
    required this.name,
    required this.password,
    this.avatarPath,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'password': password,
        'avatarPath': avatarPath,
      };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        id: map['id'],
        name: map['name'],
        password: map['password'],
        avatarPath: map['avatarPath'],
      );

  UserModel copyWith({
    int? id,
    String? name,
    String? password,
    String? avatarPath,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}
