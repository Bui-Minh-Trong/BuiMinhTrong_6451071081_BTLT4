import 'package:flutter/material.dart';

class StyledTextField extends StatelessWidget {
  final String label;
  final IconData prefixIcon;
  final int maxLines;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;

  const StyledTextField({
    super.key,
    required this.label,
    required this.prefixIcon,
    this.maxLines = 1,
    this.validator,
    this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          // Icon nằm bên trong ô nhập liệu
          prefixIcon: Icon(prefixIcon, color: const Color(0xFF1B4B4D)),
          // Bo góc viền 12px
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          // Khi người dùng click vào gõ, viền sẽ đổi màu đậm hơn
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1B4B4D), width: 2),
          ),
        ),
        validator: validator,
        onSaved: onSaved,
      ),
    );
  }
}