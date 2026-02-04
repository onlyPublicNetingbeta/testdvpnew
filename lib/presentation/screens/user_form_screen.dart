import 'package:country_detector/country_detector.dart';
import 'package:country_phone_validator/country_phone_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/user_provider.dart';

class UserFormScreen extends ConsumerStatefulWidget {
  final UserEntity? user;

  const UserFormScreen({super.key, this.user});

  @override
  ConsumerState<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends ConsumerState<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _lastNameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;

  DateTime? _birthDate;
  String? _dial;

  init() async {
    final countryDetector = CountryDetector();
    String? code = await countryDetector.isoCountryCode();
    setState(() => _dial = code);
  }

  @override
  void initState() {
    super.initState();

    _nameCtrl = TextEditingController(text: widget.user?.name ?? '');
    _lastNameCtrl = TextEditingController(text: widget.user?.lastName ?? '');
    _emailCtrl = TextEditingController(text: widget.user?.email ?? '');
    _phoneCtrl = TextEditingController(text: widget.user?.phone ?? '');
    _birthDate = widget.user?.birthDate;
    init();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  int _calculateAge(DateTime date) {
    final today = DateTime.now();
    int age = today.year - date.year;
    if (today.month < date.month ||
        (today.month == date.month && today.day < date.day)) {
      age--;
    }
    return age;
  }

  void _submit() {
    if (!_formKey.currentState!.validate() || _birthDate == null) return;

    final age = _calculateAge(_birthDate!);
    if (age < 18 || age > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Edad debe estar entre 18 y 100')),
      );
      return;
    }

    final user = UserEntity(
      id: widget.user?.id ?? DateTime.now().toIso8601String(),
      name: _nameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      birthDate: _birthDate!,
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      addresses: widget.user?.addresses ?? [],
    );

    if(widget.user?.id == null){
      ref.read(userProvider.notifier).addUser(user);
    }else{
      ref.read(userProvider.notifier).updateUser(user);
    }

    Navigator.pop(context);
  }

  Future<void> _pickBirthDate() async {

    final today = DateTime.now();
    final firstDate = DateTime(today.year - 100, today.month, today.day); // 100 años atrás
    final lastDate = DateTime(today.year - 18, today.month, today.day);   // 18 años atrás


    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(today.year - 18, today.month, today.day),
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (selectedDate != null) {
      setState(() => _birthDate = selectedDate);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user == null ? 'Nuevo usuario' : 'Editar usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) =>
                v == null || v.length < 2 ? 'Nombre no permitido' : null,
              ),
              TextFormField(
                controller: _lastNameCtrl,
                decoration: const InputDecoration(labelText: 'Apellido'),
                validator: (v) =>
                v == null || v.length < 2 ? 'Apellido no permitido' : null,
              ),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) =>
                v != null && v.contains('@') ? null : 'Email no permitido',
              ),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                keyboardType: TextInputType.phone,
                validator: (v) =>
                v == null || v.length < 7 || !CountryUtils.validatePhoneNumber(v, CountryUtils.getCountryByIsoCode(_dial!)!.dialCode) ? 'Teléfono no permitido' : null,
              ),
              const SizedBox(height: 12),
              ListTile(
                title: Text(
                  _birthDate == null
                      ? 'Seleccionar fecha de nacimiento'
                      : 'Nacimiento: ${_birthDate!.toLocal().toString().split(' ')[0]}',
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickBirthDate,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
