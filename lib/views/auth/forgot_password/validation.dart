class Validation {
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Accept empty value
    }
    if (!RegExp(r'^\+?1?\d{9,15}$').hasMatch(value)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name cannot be empty';
    }

    // Name validation (only allows letters and spaces)
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Name can only contain letters and spaces';
    }

    // Length validation
    if (value.length > 25) {
      return 'Character cannot be more than 25';
    }

    return null; // Return null if validation succeeds
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    }
    // Validate password complexity (e.g., length and character types)
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }

    // Additional custom checks (optional), e.g., character types
    if (!RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>])[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$',
    ).hasMatch(value)) {
      return 'Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character';
    }
    return null; // Return null if validation succeeds
  }

  static String? validateNewPassword(String? newPassword, String oldPassword) {
    if (newPassword == null || newPassword.isEmpty) {
      return 'Password cannot be empty';
    }

    if (newPassword.length < 8) {
      return 'Password must be at least 8 characters long';
    }

    if (!RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>])[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$',
    ).hasMatch(newPassword)) {
      return 'Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character';
    }

    if (newPassword == oldPassword) {
      return 'New password must be different from the old password';
    }

    return null; // Return null if validation succeeds
  }

  static String? validateConfirmPassword(
    String? value,
    String originalPassword,
  ) {
    if (value == null || value.isEmpty) {
      return 'Confirm password cannot be empty';
    }
    if (value != originalPassword) {
      return 'Passwords are not same'; // 🔄 Updated message
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "*Email is required";
    }

    // Regular expression for email validation
    // const emailPattern =
    //     r'^[a-zA-Z][a-zA-Z0-9._%+-]{0,63}@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    const emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

    final emailRegex = RegExp(emailPattern);

    if (!emailRegex.hasMatch(value)) {
      return "Enter a valid email address";
    }

    // Additional check for emails starting with only numbers
    if (RegExp(r'^\d+@').hasMatch(value)) {
      return "Email cannot start with only numbers";
    }

    return null;
  }

  static String? validateCategoryName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter category name';
    }
    if (value.trim().length < 3) {
      return 'Invalid category name';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'Invalid category name';
    }
    return null;
  }

  static String? validateDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter description';
    }
    if (value.trim().length < 3) {
      return 'Description is very short';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter price';
    }
    if (value.trim().length > 6) {
      return '';
    }
    if (double.tryParse(value.trim()) == null) {
      return 'Invalid number';
    }
    return null;
  }
}
