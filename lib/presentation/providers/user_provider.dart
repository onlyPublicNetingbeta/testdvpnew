import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/user_local_datasource.dart';
import '../../data/models/user_model.dart';
import '../../domain/entities/address_entity.dart';
import '../../domain/entities/user_entity.dart';

final userProvider =
StateNotifierProvider<UserNotifier, List<UserEntity>>(
      (ref) => throw UnimplementedError(),
);

class UserNotifier extends StateNotifier<List<UserEntity>> {
  final UserLocalDataSource local;

  UserNotifier(this.local) : super(local.getUsers().map((e) => e.toEntity()).toList());

  void addUser(UserEntity user) {
    state = [...state, user];
    local.saveUsers(state.map((u) => UserModel.fromEntity(u)).toList());
  }

  void updateUser(UserEntity user) {
    state = [
      for (final u in state)
        if (u.id == user.id) user else u,
    ];
    local.saveUsers(state.map((u) => UserModel.fromEntity(u)).toList());
  }

  void addAddress(String userId, AddressEntity address) {
    state = state.map((user) {
      if (user.id != userId) return user;

      final addresses = address.isMain
          ? user.addresses.map((a) => a.copyWith(isMain: false)).toList()
          : [...user.addresses];

      return user.copyWith(
        addresses: [...addresses, address],
      );
    }).toList();

    local.saveUsers(state.map((u) => UserModel.fromEntity(u)).toList());
  }

  void addOrUpdateAddress(String userId, AddressEntity address) {
    state = state.map((user) {
      if (user.id != userId) return user;

      final updatedAddresses = address.isMain
          ? user.addresses.map((a) => a.copyWith(isMain: false)).toList()
          : [...user.addresses];

      final index = updatedAddresses.indexWhere((a) => a.id == address.id);
      if (index >= 0) {
        updatedAddresses[index] = address;
      } else {
        updatedAddresses.add(address);
      }

      return user.copyWith(addresses: updatedAddresses);
    }).toList();

    local.saveUsers(state.map((u) => UserModel.fromEntity(u)).toList());
  }
}

Future<StateNotifierProvider<UserNotifier, List<UserEntity>>> createUserProvider() async {
  final prefs = await SharedPreferences.getInstance();
  final local = UserLocalDataSource(prefs);
  return StateNotifierProvider<UserNotifier, List<UserEntity>>(
        (ref) => UserNotifier(local),
  );
}
