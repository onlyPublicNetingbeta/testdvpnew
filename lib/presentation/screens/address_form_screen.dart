import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testdvp/domain/entities/user_entity.dart';
import '../../domain/entities/address_entity.dart';
import '../providers/user_provider.dart';

class AddressFormScreen extends ConsumerStatefulWidget {
  final UserEntity user;
  final AddressEntity? address;

  const AddressFormScreen({super.key, required this.user, this.address});

  @override
  ConsumerState<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends ConsumerState<AddressFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _streetCtrl;
  late final TextEditingController _neighborhoodCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _zipCtrl;

  String _label = 'Casa';
  bool _isMain = false;

  @override
  void initState() {
    super.initState();

    _streetCtrl = TextEditingController(text: widget.address?.street ?? '');
    _neighborhoodCtrl = TextEditingController(text: widget.address?.neighborhood ?? '');
    _cityCtrl = TextEditingController(text: widget.address?.city ?? '');
    _stateCtrl = TextEditingController(text: widget.address?.state ?? '');
    _zipCtrl = TextEditingController(text: widget.address?.zipCode ?? '');
    _label = widget.address?.label ?? 'Casa';
    _isMain = widget.address?.isMain ?? false;
  }

  @override
  void dispose() {
    _streetCtrl.dispose();
    _neighborhoodCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _zipCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final address = AddressEntity(
      id: widget.address?.id ?? DateTime.now().toIso8601String(),
      street: _streetCtrl.text.trim(),
      neighborhood: _neighborhoodCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      state: _stateCtrl.text.trim(),
      zipCode: _zipCtrl.text.trim(),
      label: _label,
      isMain: _isMain,
      edit: widget.address == null ? false: true,
    );

    final notifier = ref.read(userProvider.notifier);

    if (widget.address == null) {
      notifier.addOrUpdateAddress(widget.user.id, address);
    } else {
      notifier.addOrUpdateAddress(widget.user.id, address);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.address == null ? 'Nueva dirección' : 'Editar dirección'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _streetCtrl,
                decoration: const InputDecoration(labelText: 'Calle y número'),
                validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _neighborhoodCtrl,
                decoration: const InputDecoration(labelText: 'Colonia / Barrio'),
              ),
              TextFormField(
                controller: _cityCtrl,
                decoration: const InputDecoration(labelText: 'Ciudad'),
              ),
              TextFormField(
                controller: _stateCtrl,
                decoration: const InputDecoration(labelText: 'Estado'),
              ),
              TextFormField(
                controller: _zipCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Código postal'),
              ),
              DropdownButtonFormField<String>(
                value: _label,
                items: const [
                  DropdownMenuItem(value: 'Casa', child: Text('Casa')),
                  DropdownMenuItem(value: 'Trabajo', child: Text('Trabajo')),
                  DropdownMenuItem(value: 'Otro', child: Text('Otro')),
                ],
                onChanged: (v) => setState(() => _label = v!),
                decoration: const InputDecoration(labelText: 'Etiqueta'),
              ),
              SwitchListTile(
                title: const Text('Dirección principal'),
                value: _isMain,
                onChanged: (v) => setState(() => _isMain = v),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
