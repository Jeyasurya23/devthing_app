class SignupResponseModel {
  final String message;
  final String email;

  const SignupResponseModel({
    required this.message,
    required this.email,
  });

  factory SignupResponseModel.fromJson(Map<String, dynamic> json) {
    return SignupResponseModel(
      message: json['message'],
      email: json['email'],
    );
  }
}