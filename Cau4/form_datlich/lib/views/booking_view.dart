import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import '../utils/validators.dart';

class BookingView extends StatefulWidget {
  const BookingView({super.key});

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  final _formKey = GlobalKey<FormState>();
  final BookingModel _booking = BookingModel();

  // Controller để hiển thị text lên ô input
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  // Hàm gọi DatePicker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      // Mở rộng firstDate về năm 2000 để bạn có thể test thử lỗi chọn ngày quá khứ
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _booking.date = picked;
        // Format ngày đơn giản thành dd/mm/yyyy
        _dateController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  // Hàm gọi TimePicker
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _booking.time = picked;
        // Format giờ theo chuẩn của máy
        _timeController.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text('ĐẶT LỊCH HẸN', style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.teal[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 20.0),
                  child: Text(
                    'Bùi Minh Trọng - 6451071081',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
              ),

              const Text('Chọn ngày', style: TextStyle(color: Colors.grey, fontSize: 14)),
              TextFormField(
                controller: _dateController,
                readOnly: true, // Chỉ đọc, không cho gõ phím
                decoration: const InputDecoration(
                  hintText: 'Select Date',
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                onTap: () => _selectDate(context),
                validator: (value) => Validators.validateDate(_booking.date),
              ),
              const SizedBox(height: 20),

              const Text('Chọn giờ', style: TextStyle(color: Colors.grey, fontSize: 14)),
              TextFormField(
                controller: _timeController,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: 'Chọn giờ',
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                onTap: () => _selectTime(context),
                validator: (value) => Validators.validateTime(_booking.time),
              ),
              const SizedBox(height: 20),

              const Text('Chọn dịch vụ', style: TextStyle(color: Colors.grey, fontSize: 14)),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                hint: const Text('Kiểm tra tổng quát'),
                items: ['Kiểm tra tổng quát', 'Dịch vụ 2', 'Dịch vụ 3']
                    .map((String value) => DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                ))
                    .toList(),
                onChanged: (newValue) {
                  setState(() {
                    _booking.service = newValue;
                  });
                },
                validator: Validators.validateService,
                onSaved: (value) => _booking.service = value,
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Đã xác nhận đặt lịch vào ngày ${_dateController.text}')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.teal[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Xác nhận Đặt lịch', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}