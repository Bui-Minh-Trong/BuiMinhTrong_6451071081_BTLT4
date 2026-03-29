class MultiStepModel {
  // Thông tin cá nhân
  String fullName;
  String email;
  String phone;
  String address;

  //  Sở thích
  bool likeMovies;
  bool likeSports;
  double income;

  MultiStepModel({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.likeMovies = false,
    this.likeSports = false,
    this.income = 15.0,
  });
}