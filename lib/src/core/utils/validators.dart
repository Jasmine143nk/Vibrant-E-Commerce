class Validators {
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+(\.[a-zA-Z0-9]+)+");
    return emailRegex.hasMatch(email);
  }

  static bool isValidPassword(String password) {
    // At least 6 characters for now
    return password.length >= 6;
  }

  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\+?\d{7,15}$');
    return phoneRegex.hasMatch(phone);
  }

  static bool isNumeric(String value) {
    return double.tryParse(value) != null;
  }
}
