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
    return regex.hasMatch(value) ? null : 'Email inválido';
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Teléfono requerido';
    }
    return value.length >= 7 ? null : 'Teléfono inválido';
  }

  static String? age(DateTime? date) {
    if (date == null) return 'Fecha requerida';

    final now = DateTime.now();
    int age = now.year - date.year;
    if (now.month < date.month ||
        (now.month == date.month && now.day < date.day)) {
      age--;
    }

    if (age < 18 || age > 100) {
      return 'Edad inválida';
    }
    return null;
  }
}
