import 'package:file_picker/file_picker.dart';

class AdvancedFormModel {
  String fullName;
  String email;
  String phone;
  List<String> communicationChannels;
  String gender;
  String country;
  double experience;
  DateTime? dob;
  PlatformFile? cvFile;
  List<String> skills;

  AdvancedFormModel({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    List<String>? communicationChannels,
    this.gender = 'Male',
    this.country = 'Vietnam',
    this.experience = 5.0,
    this.dob,
    this.cvFile,
    List<String>? skills,
  })  : communicationChannels = communicationChannels ?? [],
        skills = skills ?? [];
}