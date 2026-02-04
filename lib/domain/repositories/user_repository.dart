import '../entities/user_entity.dart';

abstract class UserRepository {
  List<UserEntity> getUsers();
  Future<void> saveUser(UserEntity user);
}
