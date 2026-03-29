import 'package:file_picker/file_picker.dart';

class Validators {
  static String? requiredText(String? value){
    if(value == null || value.isEmpty){
      return 'Không được để trống';
    }
    return null;
  }
  static String? email(String? value){
    if(value == null || value.isEmpty){
      return 'Không được để trống email';
    }
    if(!value.contains('@')){
      return 'Email không hợp lệ !';
    }
    return null;
  }
  static String? validateFile(PlatformFile? file){
    if(file == null){
      return "Vui lòng upload Cv của bạn !";
    }
    return null;
  }
}