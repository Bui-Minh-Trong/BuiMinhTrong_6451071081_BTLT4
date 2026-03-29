class Validators {
  static String? validateInterests(List<String>? value) {
    if (value == null || value.isEmpty) {
      return 'Bạn phải chọn ít nhất 1 sở thích'; //
    }
    return null;
  }
}