import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../models/styled_profile_model.dart';
import '../utils/validators.dart';
import '../widgets/styled_text_field.dart';

class StyledProfileView extends StatefulWidget {
  const StyledProfileView({super.key});

  @override
  State<StyledProfileView> createState() => _StyledProfileViewState();
}

class _StyledProfileViewState extends State<StyledProfileView> {
  final _formKey = GlobalKey<FormState>();
  final StyledProfileModel _profile = StyledProfileModel();

  // Hàm chọn ảnh Avatar
  Future<void> _pickAvatar() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image, // Chỉ cho phép chọn file hình ảnh
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _profile.avatarPath = result.files.single.path;
      });
    }
  }

  //  gọi một AlertDialog (hộp thoại) nổi lên trên màn hình khi bấm Submit.
  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Profile Update', style: TextStyle(color: Color(0xFF1B4B4D), fontWeight: FontWeight.bold)),
          content: const Text('Are you sure you want to save changes?'), //
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(), // Đóng dialog
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Đóng dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile saved successfully!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B4B4D),
                foregroundColor: Colors.white,
              ),
              child: const Text('Yes, Save'),
            ),
          ],
        );
      },
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      _showConfirmDialog(); // Nếu Form hợp lệ, gọi hàm hiển thị Popup Dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1B4B4D),
        actions: const [Icon(Icons.account_circle, color: Colors.white), SizedBox(width: 16)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  'Bùi Minh Trọng - 6451071081',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),

              // Vùng hiển thị Avatar
              Center(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey.shade300,
                      // Nếu có đường dẫn thì load ảnh từ File, không thì dùng Icon mặc định
                      backgroundImage: _profile.avatarPath != null
                          ? FileImage(File(_profile.avatarPath!))
                          : null,
                      child: _profile.avatarPath == null
                          ? const Icon(Icons.person, size: 60, color: Colors.white)
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Nút đổi Avatar
              OutlinedButton.icon(
                onPressed: _pickAvatar,
                icon: const Icon(Icons.photo_library),
                label: const Text('Change Avatar'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF1B4B4D),
                  side: const BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(height: 32),

              // Các ô nhập liệu tái sử dụng Custom Widget
              StyledTextField(
                label: 'Full Name',
                prefixIcon: Icons.person_outline,
                validator: Validators.requiredText,
                onSaved: (val) => _profile.fullName = val!,
              ),

              StyledTextField(
                label: 'Bio',
                prefixIcon: Icons.chat_bubble_outline,
                maxLines: 3,
                validator: Validators.requiredText,
                onSaved: (val) => _profile.bio = val!,
              ),

              // Dropdown cho Giới tính với thiết kế đồng bộ
              DropdownButtonFormField<String>(
                value: _profile.gender,
                decoration: InputDecoration(
                  labelText: 'Gender', //
                  prefixIcon: const Icon(Icons.wc, color: Color(0xFF1B4B4D)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF1B4B4D), width: 2),
                  ),
                ),
                items: ['Female', 'Male', 'Other'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() { _profile.gender = val!; });
                },
              ),
              const SizedBox(height: 32),

              // Nút Submit
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: const Color(0xFF1B4B4D),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('Submit', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 12),

              // Nút Cancel
              ElevatedButton(
                onPressed: () {
                  _formKey.currentState?.reset(); // Hàm reset form mặc định của Flutter
                  setState(() { _profile.avatarPath = null; });
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: const Color(0xFFE2B980),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  elevation: 0,
                ),
                child: const Text('Cancel', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}