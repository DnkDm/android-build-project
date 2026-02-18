import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_model.dart';

class UserService {
  static const _key = 'users';

  Future<List<UserModel>> _getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => UserModel.fromMap(jsonDecode(e))).toList();
  }

  Future<void> addUser(
    String name,
    String password, {
    String? avatarPath,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getAllUsers();

    if (users.any((u) => u.name == name)) {
      throw Exception('Username already exists');
    }

    final nextId = users.isNotEmpty ? users.last.id + 1 : 1;

    final newUser = UserModel(
      id: nextId,
      name: name,
      password: password,
      avatarPath: avatarPath,
    );

    users.add(newUser);

    final stringList = users.map((u) => jsonEncode(u.toMap())).toList();
    await prefs.setStringList(_key, stringList);
    await prefs.setInt('current_user_id', nextId);
  }

  Future<bool> hasUserWithId(int id) async {
    final users = await _getAllUsers();
    return users.any((user) => user.id == id);
  }

  Future<UserModel?> getUserById(int id) async {
    final users = await _getAllUsers();
    return users.firstWhere(
      (u) => u.id == id,
      orElse: () => UserModel(id: 2, name: 'Guest', password: 'guest'),
    );
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('current_user_id');
    if (id != null) {
      return getUserById(id);
    }
    return null;
  }

  Future<void> updateUser(
    int id, {
    String? name,
    String? password,
    String? avatarPath,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getAllUsers();

    final updatedUsers =
        users.map((user) {
          if (user.id == id) {
            return user.copyWith(
              name: name,
              password: password,
              avatarPath: avatarPath,
            );
          }
          return user;
        }).toList();

    final encoded = updatedUsers.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList(_key, encoded);
  }

  Future<void> deleteUser(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getAllUsers();

    final updatedUsers = users.where((u) => u.id != id).toList();
    await prefs.setStringList(
      _key,
      updatedUsers.map((e) => jsonEncode(e.toMap())).toList(),
    );

    final currentId = prefs.getInt('current_user_id');
    if (currentId == id) {
      await prefs.remove('current_user_id');
    }
  }

  Future<UserModel?> login(String name, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getAllUsers();

    try {
      final user = users.firstWhere(
        (u) => u.name == name && u.password == password,
      );
      await prefs.setInt('current_user_id', user.id);
      return user;
    } catch (_) {
      return null;
    }
  }

  Future<void> addSystemUser({
    required int id,
    required String name,
    required String password,
    String? avatarPath, // ✅ new
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getAllUsers();

    if (users.any((u) => u.id == id || u.name == name)) return;

    final user = UserModel(
      id: id,
      name: name,
      password: password,
      avatarPath: avatarPath,
    );

    users.add(user);

    final encoded = users.map((u) => jsonEncode(u.toMap())).toList();
    await prefs.setStringList(_key, encoded);
  }

  Future<void> logout() async {
    // keep user data but mark as "signed-out" (whatever your app needs)
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('regis'); // or similar key
  }

  Future<void> deleteAccount() async {
    // zap absolutely everything stored by the app
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
