import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/profile_model.dart';
import '../utils/validators.dart';

class PersonalInfoView extends StatefulWidget {
  const PersonalInfoView({super.key});

  @override
  State<PersonalInfoView> createState() => _PersonalInfoViewState();
}

class _PersonalInfoViewState extends State<PersonalInfoView> {
  final _formKey = GlobalKey<FormState>();
  final ProfileModel _profile = ProfileModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF26656A), // Màu teal đậm giống hình
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Thông tin sinh viên
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 20.0),
                  child: Text(
                    'Bùi Minh Trọng - 6451071081',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
              ),

              // Họ và tên
              const Text('Họ và tên', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: 'Nhập tên của bạn',
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                validator: Validators.requiredText,
                onSaved: (val) => _profile.name = val!,
              ),
              const SizedBox(height: 20),

              // Tuổi
              const Text('Tuổi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              TextFormField(
                keyboardType: TextInputType.number,
                // Thêm inputFormatters vào đây:
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly, // Chỉ cho phép nhập số dương, chặn dấu âm và chữ
                ],
                decoration: const InputDecoration(
                  hintText: 'Nhập tuổi của bạn',
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                validator: Validators.validateAge, // Validator hiện tại đã bắt trường hợp bằng 0 hoặc rỗng
                onSaved: (val) => _profile.age = int.parse(val!),
              ),
              const SizedBox(height: 20),

              // Giới tính (Dropdown)
              const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              DropdownButtonFormField<String>(
                value: _profile.gender,
                decoration: const InputDecoration(
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                items: ['Nam', 'Nữ', 'Khác'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _profile.gender = val!;
                  });
                },
              ),
              const SizedBox(height: 20),

              // Tình trạng hôn nhân (Radio)
              const Text('Tình trạng hôn nhân', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              RadioListTile<String>(
                title: const Text('Độc thân'),
                value: 'Độc thân',
                groupValue: _profile.maritalStatus,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) => setState(() => _profile.maritalStatus = val!),
              ),
              RadioListTile<String>(
                title: const Text('Kết hôn'),
                value: 'Kết hôn',
                groupValue: _profile.maritalStatus,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) => setState(() => _profile.maritalStatus = val!),
              ),
              RadioListTile<String>(
                title: const Text('Ly hôn'),
                value: 'Ly hôn',
                groupValue: _profile.maritalStatus,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) => setState(() => _profile.maritalStatus = val!),
              ),
              const SizedBox(height: 10),

              // Mức thu nhập (Slider)
              const Text('Mức thu nhập', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'Mức: ${_profile.income.toInt()} tr VND',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFF26656A),
                  inactiveTrackColor: Colors.blue.withOpacity(0.2),
                  thumbColor: const Color(0xFF26656A),
                ),
                child: Slider(
                  value: _profile.income,
                  min: 0,
                  max: 30, // Giả sử mức tối đa là 30 triệu
                  divisions: 30,
                  label: '${_profile.income.toInt()} tr VND',
                  onChanged: (val) {
                    setState(() {
                      _profile.income = val;
                    });
                  },
                ),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('0\ntr VND', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  Text('10\ntr VND', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  Text('20\ntr VND', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  Text('30\ntr VND', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 60), // Khoảng trống cho nút Save
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Lưu thông tin thành công!')),
            );
          }
        },
        backgroundColor: const Color(0xFF26656A),
        shape: const CircleBorder(),
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}