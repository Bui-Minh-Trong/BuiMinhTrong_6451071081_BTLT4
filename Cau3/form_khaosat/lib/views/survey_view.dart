import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/validators.dart';

class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  final _formKey = GlobalKey<FormState>();
  final SurveyModel _survey = SurveyModel();

  // Danh sách các tùy chọn sở thích và icon tương ứng
  final List<Map<String, dynamic>> _interestOptions = [
    {'title': 'Phim ảnh (Movies)', 'icon': Icons.movie},
    {'title': 'Thể thao (Sports)', 'icon': Icons.sports_baseball},
    {'title': 'Âm nhạc (Music)', 'icon': Icons.music_note},
    {'title': 'Du lịch (Travel)', 'icon': Icons.luggage},
  ];

  // Danh sách mức độ hài lòng và icon tương ứng
  final List<Map<String, dynamic>> _satisfactionOptions = [
    {'title': 'Hài lòng (Satisfied)', 'icon': Icons.sentiment_satisfied_alt},
    {'title': 'Bình thường (Neutral)', 'icon': Icons.sentiment_neutral},
    {'title': 'Chưa hài lòng (Unsatisfied)', 'icon': Icons.sentiment_very_dissatisfied},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 16.0),
                  child: Text(
                    'Bùi Minh Trọng - 6451071081',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
              ),

              const Text('SỞ THÍCH (INTERESTS)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 8),

              // Sử dụng FormField để validate danh sách Checkbox
              FormField<List<String>>(
                initialValue: _survey.interests,
                validator: Validators.validateInterests,
                builder: (FormFieldState<List<String>> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ..._interestOptions.map((option) {
                        return CheckboxListTile(
                          title: Text(option['title']),
                          secondary: Icon(option['icon'], color: Colors.grey[700]),
                          value: state.value!.contains(option['title']),
                          onChanged: (bool? checked) {
                            setState(() {
                              if (checked == true) {
                                state.value!.add(option['title']);
                              } else {
                                state.value!.remove(option['title']);
                              }
                              state.didChange(state.value); // Báo cho FormField biết giá trị đã thay đổi
                            });
                          },
                          controlAffinity: ListTileControlAffinity.trailing,
                          contentPadding: EdgeInsets.zero,
                        );
                      }).toList(),

                      // Hiển thị khung lỗi đỏ nếu có lỗi
                      if (state.hasError)
                        Container(
                          padding: const EdgeInsets.all(8),
                          margin: const EdgeInsets.only(top: 8),
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.error_outline, color: Colors.red),
                              const SizedBox(width: 8),
                              Text(
                                state.errorText!,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 24),
              const Text('MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 8),

              ..._satisfactionOptions.map((option) {
                return RadioListTile<String>(
                  title: Text(option['title']),
                  secondary: Icon(option['icon'], color: Colors.grey[700]),
                  value: option['title'],
                  groupValue: _survey.satisfaction,
                  onChanged: (String? value) {
                    setState(() {
                      _survey.satisfaction = value!;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),

              const SizedBox(height: 24),
              const Text('GHI CHÚ THÊM (ADDITIONAL NOTES)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 8),
              TextFormField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Ghi chú thêm...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                onSaved: (value) => _survey.notes = value ?? '',
              ),

              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Gửi khảo sát thành công!')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Gửi Khảo Sát', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}