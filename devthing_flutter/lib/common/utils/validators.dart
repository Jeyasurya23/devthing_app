class Validators {
  Validators._();

  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final re = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
    if (!re.hasMatch(v)) return 'Enter a valid email';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password is required";
    }

    final password = value.trim();

    if (password.length < 8) {
      return "Password must be at least 8 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return "Password must contain at least one uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return "Password must contain at least one lowercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return "Password must contain at least one number";
    }

    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-+=/\\[\]~`]').hasMatch(password)) {
      return "Password must contain at least one special character";
    }

    return null;
  }

  static String? required(String? v, [String field = 'This field']) {
    if (v == null || v.trim().isEmpty) return '$field is required';
    return null;
  }

  static String? username(String? v) {
    if (v == null || v.isEmpty) return 'Username is required';
    if (v.length < 3) return 'At least 3 characters';
    final re = RegExp(r'^[a-zA-Z0-9_.]+$');
    if (!re.hasMatch(v)) return 'Only letters, numbers, . and _';
    return null;
  }

  static String? fullName(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Full name is required';
    }

    if (v.trim().length < 3) {
      return 'At least 3 characters';
    }

    final re = RegExp(r'^[a-zA-Z ]+$');

    if (!re.hasMatch(v.trim())) {
      return 'Only letters and spaces allowed';
    }

    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  static String? question(String? v) {
    if (v == null || v.trim().isEmpty) return 'Question cannot be empty';
    if (v.trim().length < 10) return 'Question is too short';
    if (v.length > 300) return 'Maximum 300 characters';
    return null;
  }
}
