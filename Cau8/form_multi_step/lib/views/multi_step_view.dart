import 'package:flutter/material.dart';
import '../models/multi_step_model.dart';
import '../utils/validators.dart';

class MultiStepView extends StatefulWidget {
  const MultiStepView({super.key});

  @override
  State<MultiStepView> createState() => _MultiStepViewState();
}

class _MultiStepViewState extends State<MultiStepView> {
  //  Biến quản lý mình đang ở bước số mấy (Bắt đầu từ 0)
  int _currentStep = 0;


  final _formKeyStep1 = GlobalKey<FormState>();
  final _formKeyStep2 = GlobalKey<FormState>();

  final MultiStepModel _data = MultiStepModel();

  // Hàm xử lý khi bấm nút Tiếp tục
  void _onStepContinue() {
    bool isStepValid = false;

    // Kiểm tra xem đang ở bước nào để gọi FormKey tương ứng ra validate
    if (_currentStep == 0) {
      isStepValid = _formKeyStep1.currentState?.validate() ?? false;
      if (isStepValid) _formKeyStep1.currentState?.save();
    } else if (_currentStep == 1) {
      isStepValid = _formKeyStep2.currentState?.validate() ?? false;
      if (isStepValid) _formKeyStep2.currentState?.save();
    } else {
      isStepValid = true;
    }

    // Nếu dữ liệu hợp lệ và chưa phải bước cuối cùng thì mới cho tăng _currentStep lên 1
    if (isStepValid) {
      if (_currentStep < 2) {
        setState(() {
          _currentStep += 1;
        });
      } else {
        // Nếu đang ở bước cuối và bấm, ta hiện thông báo thành công
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã hoàn tất Profile!')),
        );
      }
    }
  }

  // Hàm xử lý khi bấm nút Quay lại (Back/Cancel)
  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep -= 1; // Lùi lại 1 bước
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text('Complete Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF2E2A68),
        actions: [
          TextButton(
              onPressed: () {},
              child: const Text('Cancel', style: TextStyle(color: Colors.white70))
          )
        ],
      ),
      // Sử dụng widget Stepper 
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Bùi Minh Trọng - 6451071081',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          Expanded(
            child: Stepper(
              type: StepperType.horizontal, // Đặt Stepper nằm ngang giống bản thiết kế
              currentStep: _currentStep,
              onStepContinue: _onStepContinue, // Nối hàm xử lý Tiếp tục
              onStepCancel: _onStepCancel,     // Nối hàm xử lý Quay lại
              // controlsBuilder giúp  tự thiết kế lại 2 cái nút bấm (Next/Back)
              controlsBuilder: (BuildContext context, ControlsDetails details) {
                return Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: details.onStepContinue,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: Text(_currentStep == 2 ? 'Submit' : 'Continue'),
                        ),
                      ),
                      if (_currentStep > 0) ...[
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: details.onStepCancel,
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            child: const Text('Back'),
                          ),
                        ),
                      ]
                    ],
                  ),
                );
              },
              steps: [

                Step(
                  title: const Text('Personal Info'), //
                  isActive: _currentStep >= 0,
                  state: _currentStep > 0 ? StepState.complete : StepState.editing,
                  content: Form(
                    key: _formKeyStep1, // Gắn FormKey Bước 1
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.person, size: 40, color: Colors.white),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                          validator: Validators.requiredText,
                          onSaved: (val) => _data.fullName = val!,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder()),
                          validator: Validators.requiredText,
                          onSaved: (val) => _data.email = val!,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
                          keyboardType: TextInputType.phone,
                          validator: Validators.phoneValidator,
                          onSaved: (val) => _data.phone = val!,
                        ),
                      ],
                    ),
                  ),
                ),

                Step(
                  title: const Text('Preferences'),
                  isActive: _currentStep >= 1,
                  state: _currentStep > 1 ? StepState.complete : StepState.editing,
                  content: Form(
                    key: _formKeyStep2, // Gắn FormKey Bước 2
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Chọn sở thích của bạn:'),
                        CheckboxListTile(
                          title: const Text('Phim ảnh'),
                          value: _data.likeMovies,
                          onChanged: (val) => setState(() => _data.likeMovies = val!),
                        ),
                        CheckboxListTile(
                          title: const Text('Thể thao'),
                          value: _data.likeSports,
                          onChanged: (val) => setState(() => _data.likeSports = val!),
                        ),
                        const SizedBox(height: 20),
                        const Text('Mức thu nhập mong muốn:'),
                        Slider(
                          value: _data.income,
                          min: 0,
                          max: 50,
                          divisions: 10,
                          label: '${_data.income.toInt()} Tr',
                          onChanged: (val) => setState(() => _data.income = val),
                        ),
                      ],
                    ),
                  ),
                ),

                Step(
                  title: const Text('Confirmation'), //
                  isActive: _currentStep >= 2,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Vui lòng kiểm tra lại thông tin:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Họ tên: ${_data.fullName}'),
                              Text('Email: ${_data.email}'),
                              Text('SĐT: ${_data.phone}'),
                              const Divider(),
                              Text('Thích phim: ${_data.likeMovies ? "Có" : "Không"}'),
                              Text('Thích thể thao: ${_data.likeSports ? "Có" : "Không"}'),
                              Text('Thu nhập: ${_data.income.toInt()} Triệu'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}