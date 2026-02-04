class AddressEntity {
  final String id;
  final String street;
  final String neighborhood;
  final String city;
  final String state;
  final String zipCode;
  final String label;
  final bool isMain;
  final bool edit;

  const AddressEntity({
    required this.id,
    required this.street,
    required this.neighborhood,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.label,
    required this.isMain,
    required this.edit,
  });

  AddressEntity copyWith({
    String? id,
    String? street,
    String? neighborhood,
    String? city,
    String? state,
    String? zipCode,
    String? label,
    bool? isMain,
    bool? edit,
  }) {
    return AddressEntity(
      id: id ?? this.id,
      street: street ?? this.street,
      neighborhood: neighborhood ?? this.neighborhood,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      label: label ?? this.label,
      isMain: isMain ?? this.isMain,
      edit: edit ?? this.edit,
    );
  }
}
