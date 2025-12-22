class UserModel {
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String photo;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.photo,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> Body) {
    return UserModel(
      firstName: Body["firstName"] ?? " ",
      lastName: Body["lastName"] ?? " ",
      mobile: Body["mobile"] ?? " ",
      photo: Body["photo"] ?? " ",
      email: Body["email"] ?? " ",
    );
  }

  Map<String, dynamic> toJSON() {
    return {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
      "photo": photo,
    };
  }
}
