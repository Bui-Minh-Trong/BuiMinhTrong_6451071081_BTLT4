import 'package:file_picker/file_picker.dart';

class  ResumeModel {
  String fullname;
  String email;
  PlatformFile?  cvFile;
  bool isConfirmed;

  ResumeModel({
    this.fullname= '',
    this.email='',
    this.cvFile,
    this.isConfirmed= false,
  });
}