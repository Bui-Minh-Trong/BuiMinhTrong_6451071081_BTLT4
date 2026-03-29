import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../utils/validators.dart';

class DynamicFormView extends StatefulWidget {
  const DynamicFormView({super.key});

  @override
  State<DynamicFormView> createState() => _DynamicFormViewState();
}

class _DynamicFormViewState extends State<DynamicFormView> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _controllers = [TextEditingController()];

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addField() {
    setState(() {
      _controllers.add(TextEditingController());
    });
  }

  void _removeField(int index) {
    setState(() {
      _controllers[index].dispose();
      _controllers.removeAt(index);
    });
  }

  void _submitData() {
    if (_formKey.currentState!.validate()) {
      ContactModel contact = ContactModel(
        phoneNumbers: _controllers.map((c) => c.text).toList(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã lưu ${contact.phoneNumbers.length} số điện thoại!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thêm Số Điện Thoại', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        actions: const [Icon(Icons.account_circle, color: Colors.white), SizedBox(width: 16)],
      ),
      backgroundColor: Colors.blueGrey[50], // Nền hơi xám xanh cho giống mẫu
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          // Bật tính năng tự động validate ngay khi người dùng gõ phím
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              const Text(
                'Bùi Minh Trọng - 6451071081',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Thông tin liên hệ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: ListView.builder(
                  itemCount: _controllers.length,
                  itemBuilder: (context, index) {
                    // Lấy giá trị hiện tại của ô nhập liệu này
                    String currentText = _controllers[index].text;
                    bool isTyping = currentText.isNotEmpty;

                    // Loại bỏ khoảng trắng để đếm đúng số lượng chữ số (như +84 912... trong ảnh mẫu)
                    String cleanedText = currentText.replaceAll(' ', '');
                    bool isValid = cleanedText.length >= 10;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 12.0),
                              child: Icon(Icons.phone, color: Colors.grey),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _controllers[index],
                                keyboardType: TextInputType.phone,
                                // Bắt buộc gọi setState mỗi khi gõ phím để UI cập nhật icon xanh/đỏ
                                onChanged: (value) {
                                  setState(() {});
                                },
                                decoration: InputDecoration(
                                  labelText: 'Số điện thoại ${index + 1}',
                                  border: const UnderlineInputBorder(),

                                  // NẾU ĐÚNG: Hiện chữ Valid màu xanh. NẾU SAI: validator tự văng ra chữ màu đỏ
                                  helperText: (isTyping && isValid) ? 'Valid' : null,
                                  helperStyle: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),

                                  // Xử lý icon: Đang gõ thì xét xem đúng hay sai để hiện icon Tích Xanh hoặc Chấm Than Đỏ
                                  suffixIcon: isTyping
                                      ? Icon(
                                    isValid ? Icons.check_circle : Icons.error,
                                    color: isValid ? Colors.green : Colors.red,
                                  )
                                      : null,
                                ),
                                validator: Validators.validatePhone,
                              ),
                            ),
                            // Nút xóa (cái thùng rác đỏ)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _removeField(index),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _addField,
                icon: const Icon(Icons.add),
                label: const Text('Thêm số điện thoại'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: _submitData,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.teal[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('Submit Tất Cả', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}