import 'package:flutter/material.dart';

class Validators {
  static String? validateDate(DateTime? selectedDate) {
    if (selectedDate == null) {
      return 'Vui lòng chọn ngày';
    }

    // Lấy ngày hiện tại, bỏ qua phần giờ phút giây để so sánh cho chuẩn
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final pickedDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

    if (pickedDate.isBefore(today)) {
      return 'Ngày không hợp lệ (trong quá khứ)'; // Báo lỗi y như hình thiết kế
    }
    return null;
  }

  static String? validateTime(TimeOfDay? time) {
    if (time == null) {
      return 'Vui lòng chọn giờ';
    }
    return null;
  }

  static String? validateService(String? service) {
    if (service == null || service.isEmpty) {
      return 'Vui lòng chọn dịch vụ';
    }
    return null;
  }
}