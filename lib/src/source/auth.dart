class Auth {
  static const String accountNumber = '20212020451';

  static String? _name;
  static String? _email;
  static String? _phone;
  static String? _registeredPassword;

  static bool get isRegistered => _email != null;

  static void register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    _name = name;
    _email = email;
    _phone = phone;
    _registeredPassword = password;
  }

  static bool login({required String email, required String password}) {
    final isInstitutional = RegExp(r'^[\w\.\-]+@unah\.hn$').hasMatch(email);
    final isDigitsAndLen = RegExp(r'^\d{6,}$').hasMatch(password);
    final matchesAccount = password == accountNumber;

    if (!isInstitutional) return false;
    if (!isDigitsAndLen) return false;

    if (isRegistered && email != _email) return false;

    return matchesAccount;
  }
}
