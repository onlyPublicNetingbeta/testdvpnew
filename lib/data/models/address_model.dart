import '../../domain/entities/address_entity.dart';

class AddressModel extends AddressEntity {
  AddressModel({
    required super.id,
    required super.street,
    required super.city,
    required super.state,
    required super.zipCode,
    required super.label,
    required super.isMain,
    required super.neighborhood,
    required super.edit,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] as String,
      edit: json['edit'] as bool,
      street: json['street'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
      label: json['label'] as String,
      neighborhood: json['neighborhood'] as String,
      isMain: json['isMain'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'street': street,
    'city': city,
    'neighborhood': neighborhood,
    'state': state,
    'zipCode': zipCode,
    'label': label,
    'isMain': isMain,
    'edit': edit,
  };

  factory AddressModel.fromEntity(AddressEntity entity) {
    return AddressModel(
      id: entity.id,
      street: entity.street,
      neighborhood: entity.neighborhood,
      city: entity.city,
      state: entity.state,
      zipCode: entity.zipCode,
      label: entity.label,
      isMain: entity.isMain,
      edit: entity.edit,
    );
  }

  AddressEntity toEntity() {
    return AddressEntity(
      id: id,
      street: street,
      neighborhood: neighborhood,
      city: city,
      state: state,
      zipCode: zipCode,
      label: label,
      isMain: isMain,
      edit: edit,
    );
  }
}
