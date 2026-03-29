import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/resume_model.dart';
import '../utils/validator.dart';
import '../widgets/custom_text_file.dart';

class UploadCvView extends StatefulWidget {
  const UploadCvView({super.key});

  @override
  State<UploadCvView> createState() => _UploadCvViewState();
}

class _UploadCvViewState extends State<UploadCvView> {
  final _formKey = GlobalKey<FormState>();
  final ResumeModel _resume = ResumeModel();

  // Hàm bất đồng bộ (async/await) để gọi hệ thống mở trình duyệt file
  Future<void> _pickFile(FormFieldState<PlatformFile> state) async {
    // Gọi thư viện file_picker, chỉ cho phép chọn file PDF hoặc DOCX [cite: 132]
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      // Nếu người dùng chọn file, cập nhật dữ liệu và báo cho FormField biết
      setState(() {
        _resume.cvFile = result.files.first;
        state.didChange(_resume.cvFile); // Trigger validate lại để tắt dòng lỗi đỏ đi
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('Bài 5: Form upload hồ sơ', style: TextStyle(color: Colors.white)), // [cite: 124]
        backgroundColor: const Color(0xFF1F4E5B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Bùi Minh Trọng - 6451071081',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
              ),

              // Tái sử dụng Widget đã tạo ở Bước 5
              CustomTextField(
                label: 'Họ và tên', // [cite: 125]
                hint: 'Full Name', // [cite: 126]
                validator: Validators.requiredText,
                onSaved: (val) => _resume.fullname = val!,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Email', // [cite: 128]
                hint: 'Hint Email', // [cite: 129]
                validator: Validators.email,
                onSaved: (val) => _resume.email = val!,
              ),
              const SizedBox(height: 20),

              const Text('File Picker', style: TextStyle(fontWeight: FontWeight.bold)), // [cite: 131]
              const Text('CV (Định dạng: PDF, DOCX)', style: TextStyle(color: Colors.grey, fontSize: 13)), // [cite: 132]
              const SizedBox(height: 8),

              // Tại sao dùng FormField ở đây?
              // Vì nút bấm Chọn File không phải là TextFormField nên Form của Flutter
              // không tự động bắt lỗi được. Ta dùng FormField bọc nó lại để nối nó vào luồng Validate chung.
              FormField<PlatformFile>(
                validator: Validators.validateFile,
                builder: (FormFieldState<PlatformFile> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(color: state.hasError ? Colors.red : Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                          // Đổi màu nền nhẹ nếu bị lỗi
                          color: state.hasError ? Colors.red.shade50 : Colors.transparent,
                        ),
                        child: Row(
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => _pickFile(state),
                              icon: const Icon(Icons.upload_file),
                              label: const Text('Chọn Tệp CV'), // [cite: 133]
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade300,
                                foregroundColor: Colors.black,
                                elevation: 0,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Nếu đã có file thì hiện tên file và icon PDF [cite: 135]
                            if (_resume.cvFile != null)
                              Expanded(
                                child: Row(
                                  children: [
                                    const Icon(Icons.picture_as_pdf, color: Colors.red),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        _resume.cvFile!.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                          ],
                        ),
                      ),
                      // Hiện dòng chữ lỗi màu đỏ bên dưới nếu chưa chọn file [cite: 134]
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(top: 8, left: 12),
                          child: Text(
                            state.errorText!,
                            style: const TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 20),
              CheckboxListTile(
                title: const Text('Tôi xác nhận thông tin là chính xác.'), // [cite: 136]
                value: _resume.isConfirmed,
                onChanged: (val) {
                  setState(() {
                    _resume.isConfirmed = val!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _resume.isConfirmed
                    ? () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Đã nộp CV: ${_resume.cvFile!.name}')),
                    );
                  }
                }
                    : null, // Nút sẽ bị xám (disable) nếu chưa check xác nhận
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.orange[300],
                  disabledBackgroundColor: Colors.orange[100],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('Nộp Hồ Sơ', style: TextStyle(fontSize: 16)), // [cite: 139]
              ),
            ],
          ),
        ),
      ),
    );
  }
}