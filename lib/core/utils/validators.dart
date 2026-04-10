class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'campo inválido';
    }
    return null;
  }

  static String onlyDigits(String value) {
    return value.replaceAll(RegExp(r'[^0-9]'), '');
  }

  static bool isCpfValid(String cpf) {
    final digits = onlyDigits(cpf);
    if (digits.length != 11) return false;
    if (RegExp(r'^(\d)\1*$').hasMatch(digits)) return false;

    int calcDigit(String base, int factor) {
      var sum = 0;
      for (var i = 0; i < base.length; i++) {
        sum += int.parse(base[i]) * (factor - i);
      }
      final mod = sum % 11;
      return mod < 2 ? 0 : 11 - mod;
    }

    final first = calcDigit(digits.substring(0, 9), 10);
    final second = calcDigit('${digits.substring(0, 9)}$first', 11);
    return digits.endsWith('$first$second');
  }

  static String? fullName(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    final parts = value!.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) return 'informe nome e sobrenome';
    return null;
  }

  static String? cpf(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    if (!isCpfValid(value!)) return 'cpf inválido';
    return null;
  }

  static String? phoneComplete(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    if (onlyDigits(value!).length != 11) return 'campo inválido';
    return null;
  }

  static String? username(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    if (value!.trim().length < 5) return 'mínimo de 5 caracteres';
    return null;
  }

  static String? password(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    if (value!.trim().length < 5) return 'mínimo de 5 caracteres';
    return null;
  }

  static String? dateOfBirth(String? value) {
    final required = requiredField(value);
    if (required != null) return required;
    try {
      final parts = value!.split('/');
      if (parts.length != 3) return 'campo inválido';
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      final date = DateTime(year, month, day);
      if (date.day != day || date.month != month || date.year != year) {
        return 'campo inválido';
      }
      final now = DateTime.now();
      var age = now.year - date.year;
      if (DateTime(now.year, date.month, date.day).isAfter(now)) {
        age--;
      }
      if (age <= 10) return 'idade deve ser maior que 10 anos';
      return null;
    } catch (_) {
      return 'campo inválido';
    }
  }
}
