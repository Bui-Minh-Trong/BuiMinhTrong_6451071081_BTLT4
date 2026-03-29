class ProfileModel {
  String name;
  int age;
  String gender;
  String maritalStatus;
  double income;

  ProfileModel({
    this.name = '',
    this.age = 0,
    this.gender = 'Nam',
    this.maritalStatus = 'Kết hôn', // Default theo ảnh mẫu
    this.income = 15.0,
  });
}