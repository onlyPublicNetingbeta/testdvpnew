import '../../domain/entities/user_entity.dart';
import 'address_model.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.lastName,
    required super.birthDate,
    required super.email,
    required super.phone,
    required super.addresses,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      lastName: json['lastName'],
      birthDate: DateTime.parse(json['birthDate']),
      email: json['email'],
      phone: json['phone'],
      addresses: (json['addresses'] as List)
          .map((e) => AddressModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'lastName': lastName,
    'birthDate': birthDate.toIso8601String(),
    'email': email,
    'phone': phone,
    'addresses':
    addresses.map((e) => (e as AddressModel).toJson()).toList(),
  };

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      lastName: entity.lastName,
      birthDate: entity.birthDate,
      email: entity.email,
      phone: entity.phone,
      addresses: entity.addresses
          .map((e) => AddressModel.fromEntity(e))
          .toList(),
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      lastName: lastName,
      birthDate: birthDate,
      email: email,
      phone: phone,
      addresses: addresses.map((e) => (e as AddressModel).toEntity()).toList(),
    );
  }

}
