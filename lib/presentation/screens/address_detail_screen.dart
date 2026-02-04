import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/address_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/user_provider.dart';
import 'address_form_screen.dart';

class AddressDetailScreen extends ConsumerWidget {
  final UserEntity user;
  final AddressEntity address;

  const AddressDetailScreen({
    super.key,
    required this.user,
    required this.address,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Dirección')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Calle: ${address.street}', style: const TextStyle(fontSize: 16)),
            Text('Colonia / Barrio: ${address.neighborhood}', style: const TextStyle(fontSize: 16)),
            Text('Ciudad: ${address.city}', style: const TextStyle(fontSize: 16)),
            Text('Estado: ${address.state}', style: const TextStyle(fontSize: 16)),
            Text('Código postal: ${address.zipCode}', style: const TextStyle(fontSize: 16)),
            Text('Etiqueta: ${address.label}', style: const TextStyle(fontSize: 16)),
            Row(
              children: [
                const Text('Principal: ', style: TextStyle(fontSize: 16)),
                Icon(address.isMain ? Icons.star : Icons.star_border, color: Colors.amber),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final edited = await Navigator.push<AddressEntity>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddressFormScreen(
                      user: user,
                      address: address,
                    ),
                  ),
                ).whenComplete((){
                  Navigator.pop(context);
                });
              },
              child: const Text('Editar'),
            ),
          ],
        ),
      ),
    );
  }
}
