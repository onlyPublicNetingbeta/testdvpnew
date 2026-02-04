import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/encryption/xxtea_helper.dart';
import '../models/user_model.dart';

class UserLocalDataSource {
  static const _key = 'users';

  final SharedPreferences prefs;

  UserLocalDataSource(this.prefs);

  List<UserModel> getUsers() {
    final encrypted = prefs.getString(_key);
    if (encrypted == null) return [];

    final decrypted = XXTeaHelper.decrypt(encrypted);
    final List decoded = jsonDecode(decrypted!);
    return decoded.map((e) => UserModel.fromJson(e)).toList();
  }

  Future<void> saveUsers(List<UserModel> users) async {
    final jsonString = jsonEncode(users.map((e) => e.toJson()).toList());
    final encrypted = XXTeaHelper.encrypt(jsonString);
    await prefs.setString(_key, encrypted!);
  }
}
