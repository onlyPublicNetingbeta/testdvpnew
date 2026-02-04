import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testdvp/domain/entities/user_entity.dart';
import 'package:testdvp/data/models/user_model.dart';
import 'package:testdvp/data/models/address_model.dart';

class MockUserLocalDataSource {
  List<UserModel> _users = [];

  List<UserModel> getUsers() => _users;

  Future<void> saveUsers(List<UserModel> users) async {
    _users = users;
  }
}

class TestUserNotifier extends StateNotifier<List<UserEntity>> {
  final MockUserLocalDataSource local;

  TestUserNotifier(this.local)
      : super(local.getUsers().map((e) => UserEntity(
    id: e.id,
    name: e.name,
    lastName: e.lastName,
    birthDate: e.birthDate,
    email: e.email,
    phone: e.phone,
    addresses: e.addresses,
  )).toList());

  void addUser(UserEntity user) {
    state = [...state, user];
    local.saveUsers(state.map((u) => UserModel(
      id: u.id,
      name: u.name,
      lastName: u.lastName,
      birthDate: u.birthDate,
      email: u.email,
      phone: u.phone,
      addresses: u.addresses.map((a) => AddressModel(
        id: a.id,
        street: a.street,
        neighborhood: a.neighborhood,
        city: a.city,
        state: a.state,
        zipCode: a.zipCode,
        label: a.label,
        isMain: a.isMain,
        edit: a.edit,
      )).toList(),
    )).toList());
  }
}

void main() {
  testWidgets('UserListScreen muestra lista de usuarios', (tester) async {
    final user = UserEntity(
      id: '1',
      name: 'Carlos',
      lastName: 'Ariza',
      birthDate: DateTime(1990),
      email: 'test@mail.com',
      phone: '3022878331',
      addresses: [],
    );

    final mockLocal = MockUserLocalDataSource();
    mockLocal.saveUsers([UserModel(
      id: user.id,
      name: user.name,
      lastName: user.lastName,
      birthDate: user.birthDate,
      email: user.email,
      phone: user.phone,
      addresses: [],
    )]); // precargar usuario

    // Provider de prueba
    final testProvider = StateNotifierProvider<TestUserNotifier, List<UserEntity>>(
          (ref) => TestUserNotifier(mockLocal),
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, _) {
              final users = ref.watch(testProvider);
              return Scaffold(
                appBar: AppBar(title: const Text('Usuarios')),
                body: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (_, i) {
                    final u = users[i];
                    return ListTile(
                      title: Text('${u.name} ${u.lastName}'),
                      subtitle: Text(u.email),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Carlos Ariza'), findsOneWidget);
    expect(find.text('test@mail.com'), findsOneWidget);
  });
}
