import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';
import 'address_list_screen.dart';

class UserDetailScreen extends StatelessWidget {
  final UserEntity user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de usuario')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${user.name} ${user.lastName}',
                style: Theme.of(context).textTheme.headlineSmall),
            Text(user.email),
            Text('Teléfono: ${user.phone}'),
            Text('Edad: ${user.age}'),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text('Direcciones'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddressListScreen(user: user),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
