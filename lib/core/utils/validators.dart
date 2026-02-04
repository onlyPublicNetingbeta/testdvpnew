class Validators {
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo requerido';
    }
    if (value.trim().length < 2) {
      return 'Mínimo 2 caracteres';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email requerido';
    }
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return regex.hasMatch(value) ? null : 'Email no permitido';
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Teléfono requerido';
    }
    return value.length >= 7 ? null : 'Teléfono no permitido';
  }
}
