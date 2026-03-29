class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập số điện thoại';
    }
    // "Số điện thoại phải có ít nhất 10 chữ số"
    if (value.length < 10) {
      return 'Số điện thoại phải có ít nhất 10 chữ số.';
    }
    return null;
  }
}