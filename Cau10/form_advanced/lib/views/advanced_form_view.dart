import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/advanced_form_model.dart';
import '../utils/validators.dart';

class AdvancedFormView extends StatefulWidget {
  const AdvancedFormView({super.key});

  @override
  State<AdvancedFormView> createState() => _AdvancedFormViewState();
}

class _AdvancedFormViewState extends State<AdvancedFormView> {
  final _formKey = GlobalKey<FormState>();
  AdvancedFormModel _data = AdvancedFormModel();

  // Quản lý Focus để chuyển bằng nút Next trên bàn phím
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  // Controller cho các ô cần hiển thị text phụ thuộc
  final TextEditingController _dobController = TextEditingController();

  // Trạng thái Loading của nút Submit
  bool _isLoading = false;

  @override
  void dispose() {
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _dobController.dispose();
    super.dispose();
  }

  // Hàm Reset form về trạng thái ban đầu
  void _resetForm() {
    _formKey.currentState?.reset();
    _dobController.clear();
    setState(() {
      _data = AdvancedFormModel(); // Khởi tạo lại data mới tinh
    });
  }

  // Giả lập gửi dữ liệu lên server với trạng thái Loading
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _isLoading = true; // Bật vòng xoay loading, khóa nút
      });

      // Giả lập chờ API 2 giây
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false; // Tắt loading
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Form submitted successfully (mock)')),
        );
      }
    }
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _data.dob = picked;
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  Future<void> _pickFile(FormFieldState<PlatformFile> state) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null) {
      setState(() {
        _data.cvFile = result.files.first;
        state.didChange(_data.cvFile);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('Advanced Form', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey[800],
        actions: const [Icon(Icons.account_circle, color: Colors.white), SizedBox(width: 16)],
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction, // Validate realtime
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Bùi Minh Trọng - 6451071081',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
              ),

              // Full Name
              const Text('Full Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: 'Full Name',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  suffixText: 'Done', // Giống mẫu thiết kế
                ),
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_emailFocus),
                validator: Validators.requiredText,
                onSaved: (val) => _data.fullName = val!,
              ),
              const SizedBox(height: 12),

              // Hàng Email & Phone
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Email', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        TextFormField(
                          focusNode: _emailFocus,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'Email',
                            suffixIcon: Icon(Icons.alternate_email),
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_phoneFocus),
                          validator: Validators.email,
                          onSaved: (val) => _data.email = val!,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Phone Number', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        TextFormField(
                          focusNode: _phoneFocus,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(
                            hintText: '123 456 7890',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          textInputAction: TextInputAction.done,
                          validator: Validators.requiredText,
                          onSaved: (val) => _data.phone = val!,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Preferred Communication Channels (Checkbox)
              const Text('Preferred Communication Channels', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Row(
                children: ['Email', 'Phone', 'SMS'].map((channel) {
                  return Expanded(
                    child: CheckboxListTile(
                      title: Text(channel, style: const TextStyle(fontSize: 13)),
                      value: _data.communicationChannels.contains(channel),
                      onChanged: (bool? value) {
                        setState(() {
                          if (value == true) {
                            _data.communicationChannels.add(channel);
                          } else {
                            _data.communicationChannels.remove(channel);
                          }
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  );
                }).toList(),
              ),

              // Gender (Radio)
              const Text('Gender', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Row(
                children: ['Male', 'Female', 'other'].map((gender) {
                  return Expanded(
                    child: RadioListTile<String>(
                      title: Text(gender, style: const TextStyle(fontSize: 13)),
                      value: gender,
                      groupValue: _data.gender,
                      onChanged: (String? value) {
                        setState(() { _data.gender = value!; });
                      },
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),

              // Country & Experience
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Country', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        DropdownButtonFormField<String>(
                          value: _data.country,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          items: ['Vietnam', 'USA', 'Japan'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (val) {
                            setState(() { _data.country = val!; });
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Experience (Years)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        Slider(
                          value: _data.experience,
                          min: 0,
                          max: 10,
                          divisions: 10,
                          onChanged: (val) {
                            setState(() { _data.experience = val; });
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('0', style: TextStyle(fontSize: 12)),
                            Text('${_data.experience.toInt()} Years', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            const Text('10', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Date of Birth & File Picker
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Date of Birth', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        TextFormField(
                          controller: _dobController,
                          readOnly: true,
                          decoration: const InputDecoration(
                            hintText: '12 / 05 / 1995',
                            suffixIcon: Icon(Icons.calendar_today),
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          onTap: _pickDate,
                          validator: (value) => Validators.dateValidator(_data.dob),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Upload CV', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        FormField<PlatformFile>(
                          validator: Validators.fileValidator,
                          builder: (FormFieldState<PlatformFile> state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () => _pickFile(state),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: state.hasError ? Colors.red : Colors.grey),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _data.cvFile != null ? _data.cvFile!.name : 'No file',
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontSize: 13),
                                          ),
                                        ),
                                        const Icon(Icons.cloud_upload),
                                      ],
                                    ),
                                  ),
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4, left: 12),
                                    child: Text(state.errorText!, style: const TextStyle(color: Colors.red, fontSize: 12)),
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Skills
              const Text('Skills', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Row(
                children: ['Python', 'Dart', 'Project Management'].map((skill) {
                  return Expanded(
                    child: CheckboxListTile(
                      title: Text(skill, style: const TextStyle(fontSize: 12)),
                      value: _data.skills.contains(skill),
                      onChanged: (bool? value) {
                        setState(() {
                          if (value == true) {
                            _data.skills.add(skill);
                          } else {
                            _data.skills.remove(skill);
                          }
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Nút bấm Reset và Submit
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isLoading ? null : _resetForm,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.blueGrey[800],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: const Text('Reset Form'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      // Nếu đang loading thì disable nút (gán null)
                      onPressed: _isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.orange[300],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                      )
                          : const Text('Submit'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}