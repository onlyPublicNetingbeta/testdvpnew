import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_datasource.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource local;

  UserRepositoryImpl(this.local);

  @override
  List<UserEntity> getUsers() => local.getUsers();

  @override
  Future<void> saveUser(UserEntity user) async {
    final users = local.getUsers();
    users.add(user as UserModel);
    await local.saveUsers(users);
  }
}
