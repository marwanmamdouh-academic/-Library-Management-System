class Auth
{
  final String message;
  final bool statusCode;
  User? user;
  Auth({required this.message, required this.statusCode,this.user});
  factory Auth.fromJson(Map json)
  {
    if(json["user"] == null)
      return Auth(message: json["message"], statusCode: json["statusCode"]);
    else
      return Auth(message: json["message"], statusCode: json["statusCode"],user: User.fromJson(json["user"]));

  }
}
class User
{
  final String? name;
  final String? email;
  final String? phoneNumber;

  User({required this.name, required this.email, required this.phoneNumber});
  factory User.fromJson(Map json)
  {
    return User(name: json["name"], email: json["email"], phoneNumber: json["phoneNumber"]);
  }
}