import 'address_entity.dart';

class UserEntity {
  final String id;
  final String name;
  final String lastName;
  final DateTime birthDate;
  final String email;
  final String phone;
  final List<AddressEntity> addresses;

  const UserEntity({
    required this.id,
    required this.name,
    required this.lastName,
    required this.birthDate,
    required this.email,
    required this.phone,
    required this.addresses,
  });

  int get age {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  UserEntity copyWith({
    String? id,
    String? name,
    String? lastName,
    DateTime? birthDate,
    String? email,
    String? phone,
    List<AddressEntity>? addresses,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      addresses: addresses ?? this.addresses,
    );
  }
}
