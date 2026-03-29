import 'package:flutter/material.dart';
import '../models/account_model.dart';
import '../utils/validators.dart';

class AdvancedRegisterView extends StatefulWidget {
  const AdvancedRegisterView({super.key});

  @override
  State<AdvancedRegisterView> createState() => _AdvancedRegisterViewState();
}

class _AdvancedRegisterViewState extends State<AdvancedRegisterView> {
  final _formKey = GlobalKey<FormState>();
  final AccountModel _account = AccountModel();

  //  Dùng TextEditingController cho mật khẩu để lấy giá trị kiểm tra realtime
  final TextEditingController _passController = TextEditingController();

  //  FocusNode giúp ta điều khiển việc con trỏ nhấp nháy chuyển từ ô này sang ô khác
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passFocus = FocusNode();
  final FocusNode _confirmPassFocus = FocusNode();

  //  Biến trạng thái để ẩn/hiện chữ của mật khẩu
  bool _obscurePass = true;
  bool _obscureConfirmPass = true;

  @override
  void dispose() {
    // Luôn phải dọn dẹp các Controller và FocusNode khi màn hình bị hủy để tránh tràn bộ nhớ
    _passController.dispose();
    _emailFocus.dispose();
    _passFocus.dispose();
    _confirmPassFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Đăng ký Tài khoản Nâng cao', style: TextStyle(color: Colors.white, fontSize: 16)), //
        backgroundColor: const Color(0xFF386A6F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,

          autovalidateMode: AutovalidateMode.onUserInteraction,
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

              const Text('Đăng ký Tài khoản', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), // [cite: 154]
              const SizedBox(height: 24),

              // Họ tên
              TextFormField(
                decoration: const InputDecoration(labelText: 'Họ tên', enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey))), // [cite: 155]
                textInputAction: TextInputAction.next, // Đổi nút Enter trên bàn phím thành nút "Next"
                onFieldSubmitted: (_) {
                  // Khi bấm Next, chuyển con trỏ sang ô Email
                  FocusScope.of(context).requestFocus(_emailFocus);
                },
                validator: Validators.requiredText,
                onSaved: (val) => _account.fullName = val!,
              ),
              const SizedBox(height: 16),

              //  Email
              TextFormField(
                focusNode: _emailFocus, // Gắn cờ FocusNode vào đây
                decoration: const InputDecoration(labelText: 'Email', enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey))), // [cite: 156]
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_passFocus);
                },
                validator: Validators.email,
                onSaved: (val) => _account.email = val!,
              ),
              const SizedBox(height: 16),

              //  Mật khẩu
              TextFormField(
                controller: _passController, // Gắn Controller để lát nữa so sánh
                focusNode: _passFocus,
                obscureText: _obscurePass,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                  // Biểu tượng con mắt để toggle ẩn hiện
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                    onPressed: () {
                      setState(() {
                        _obscurePass = !_obscurePass; // Đảo ngược trạng thái ẩn/hiện
                      });
                    },
                  ),
                ),
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_confirmPassFocus);
                },
                onChanged: (value) {
                  // Gọi setState rỗng để Form tự động validate lại do mình đang dùng AutovalidateMode
                  setState(() {});
                },
                validator: Validators.strongPassword,
                onSaved: (val) => _account.password = val!,
              ),
              const SizedBox(height: 16),

              //  Xác nhận mật khẩu
              TextFormField(
                focusNode: _confirmPassFocus,
                obscureText: _obscureConfirmPass,
                decoration: InputDecoration(
                  labelText: 'Xác nhận mật khẩu',
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                  // Khung lỗi hiện màu đỏ
                  errorStyle: const TextStyle(color: Colors.red),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirmPass ? Icons.visibility_off : Icons.visibility, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPass = !_obscureConfirmPass;
                      });
                    },
                  ),
                ),
                textInputAction: TextInputAction.done,
                validator: (value) => Validators.confirmPassword(_passController.text, value),
              ),
              const SizedBox(height: 40),

              // Nút Submit
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đăng ký thành công!')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: const Color(0xFF5A8B91),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('Đăng ký', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}