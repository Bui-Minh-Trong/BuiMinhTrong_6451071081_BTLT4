import 'package:file_picker/file_picker.dart';

class Validators {
  static String? requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required field';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required field';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Invalid email format'; // Lỗi email
    }
    return null;
  }

  static String? dateValidator(DateTime? date) {
    if (date == null) return 'Required field';
    return null;
  }

  static String? fileValidator(PlatformFile? file) {
    if (file == null) return 'Required field';
    return null;
  }
}