import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testdvp/domain/entities/user_entity.dart';
import 'package:testdvp/presentation/widgets/user_tile.dart';

void main() {
  testWidgets('UserTile renderiza nombre y email', (tester) async {
    final user = UserEntity(
      id: '1',
      name: 'Carlos',
      lastName: 'Ariza',
      birthDate: DateTime(1990),
      email: 'test@mail.com',
      phone: '1234567',
      addresses: [],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UserTile(user: user),
        ),
      ),
    );


    expect(find.text('Carlos Ariza'), findsOneWidget);
    expect(find.text('test@mail.com'), findsOneWidget);
  });
}
