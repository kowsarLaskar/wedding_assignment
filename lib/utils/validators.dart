class Validators {
  static String? validateEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(email)) return "Enter a valid email";
    return null;
  }

  static String? validatePhone(String phone) {
    if (phone.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(phone)) {
      return "Enter a valid 10-digit phone number";
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.length < 6) return "Password must be at least 6 characters";
    return null;
  }
}
