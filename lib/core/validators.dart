class Validator {
  static String? validateNotEmpty(String? value, {String name = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$name is required';
    }
    return null;
  }

  static String? validateImage(dynamic image) {
    if (image == null) {
      return 'Image is required';
    }
    return null;
  }

  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an age.';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number.';
    }
    if (double.parse(value) <= 0) {
      return 'Age must be a positive number.';
    }
    return null;
  }
}
