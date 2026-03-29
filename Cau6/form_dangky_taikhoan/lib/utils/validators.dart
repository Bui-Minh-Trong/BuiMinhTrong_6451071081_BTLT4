class Validators {
  // Kiểm tra rỗng
  static String? requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Không được để trống';
    }
    return null;
  }

  // Kiểm tra email
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }
    if (!value.contains('@')) {
      return 'Email không hợp lệ';
    }
    return null;
  }

  // Kiểm tra mật khẩu mạnh
  static String? strongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }
    if (value.length < 6) {
      return 'Mật khẩu quá ngắn';
    }
    // Dùng Regex (biểu thức chính quy) để kiểm tra xem có chứa ký tự đặc biệt không
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Hơi yếu, hãy thêm ký tự đặc biệt';
    }
    return null;
  }

  // Kiểm tra khớp mật khẩu
  static String? confirmPassword(String? password, String? confirmValue) {
    if (confirmValue == null || confirmValue.isEmpty) {
      return 'Vui lòng xác nhận mật khẩu';
    }
    if (password != confirmValue) {
      return 'Mật khẩu xác nhận chưa khớp.';
    }
    return null;
  }
}