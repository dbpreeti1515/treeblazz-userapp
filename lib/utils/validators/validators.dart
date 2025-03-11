class Validator {
  // VALIDATE EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? 'Enter a valid email address' : null;
  }

  // VALIDATE PASSWORD
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    } else if (value.length < 8) {
      return "Password must be at least 8 characters long";
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return 'Password must contain at least one number';
    } else if (!RegExp(r'(?=.*[@#$%^&+=])').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  // VALIDATE CONTACT NUMBER
  static String? validateContactNo(String? value) {
    if (value!.isEmpty || value.length < 10 || value.length > 20) {
      return "Please enter valid contact no";
    }
    return null;
  }

  // VALIDATE CONFIRM PASSWORD
  static String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != valController) {
      return 'Passwords do not match';
    }
    return null;
  }

  // VALIDATE NULL VALUE
  static String? nullValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }

  static String? validateCancellationMessage(String? message) {
    if (message!.trim().isEmpty) {
      return "Message cannot be empty";
    } else if (message == " ") {
      return "Message cannot be a single space";
    } else if (message.trim().length < 10) {
      return "Message must be at least 10 characters";
    }
    return null;
  }

  // VALIDATE NAME -- No Special Characters Allowed, No Numbers Allowed, Min 2 Characters
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Name is required";
    } else if (value.length < 4 || value.length > 20) {
      return "Name must be between 4 and 20 characters long";
    } else if (!RegExp(r'^[a-zA-Z][a-zA-Z ]+$').hasMatch(value)) {
      return "Unvalid Name";
    }
    return null;
  }
}
