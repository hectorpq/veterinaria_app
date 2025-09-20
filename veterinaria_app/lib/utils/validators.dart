class Validators {
  // Validación de email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'El correo electrónico es obligatorio';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Ingrese un correo electrónico válido';
    }

    return null;
  }

  // Validación de contraseña
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es obligatoria';
    }

    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }

    return null;
  }

  // Validación de campos requeridos
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Este campo'} es obligatorio';
    }
    return null;
  }

  // Validación de nombre
  static String? name(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es obligatorio';
    }

    if (value.length < 2) {
      return 'El nombre debe tener al menos 2 caracteres';
    }

    if (value.length > 50) {
      return 'El nombre no puede exceder 50 caracteres';
    }

    return null;
  }

  // Validación de edad
  static String? age(String? value) {
    if (value == null || value.isEmpty) {
      return 'La edad es obligatoria';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Ingrese una edad válida';
    }

    if (age < 0 || age > 50) {
      return 'Ingrese una edad entre 0 y 50 años';
    }

    return null;
  }

  // Validación de teléfono
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Es opcional
    }

    final phoneRegex = RegExp(r'^[0-9]{8,15}$');
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[\s\-\(\)]'), ''))) {
      return 'Ingrese un número de teléfono válido';
    }

    return null;
  }

  // Validación de observaciones
  static String? observations(String? value) {
    if (value != null && value.length > 500) {
      return 'Las observaciones no pueden exceder 500 caracteres';
    }
    return null;
  }

  // Validación de confirmación de contraseña
  static String? confirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirme su contraseña';
    }

    if (value != password) {
      return 'Las contraseñas no coinciden';
    }

    return null;
  }
}
