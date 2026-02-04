import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/address_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/user_provider.dart';
import 'address_detail_screen.dart';
import 'address_form_screen.dart';

class AddressListScreen extends ConsumerWidget {
  final UserEntity user;

  const AddressListScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(userProvider);
    final currentUser = users.firstWhere((u) => u.id == user.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Direcciones')),
      body: ListView.builder(
        itemCount: currentUser.addresses.length,
        itemBuilder: (_, i) {
          final addr = currentUser.addresses[i];
          return ListTile(
            title: Text(addr.street),
            subtitle: Text('${addr.city}, ${addr.state}'),
            trailing: addr.isMain
                ? const Icon(Icons.star, color: Colors.amber)
                : null,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddressDetailScreen(
                    user: currentUser,
                    address: addr,
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          Navigator.push<AddressEntity>(
            context,
            MaterialPageRoute(
              builder: (_) => AddressFormScreen(user: currentUser),
            ),
          );
        },
      ),
    );
  }
}
