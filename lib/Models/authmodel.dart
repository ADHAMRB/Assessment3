class Authmodel {
  final String message;
  final bool status;
  final User user;

  Authmodel({required this.message, required this.status, required this.user});

  factory Authmodel.fromJson(Map<String,dynamic> json){
    return Authmodel(message: json["message"], status: json["status"], user: json["user"]);
  }
}

class User{
  final String name;
  final String email;
  final String password; 
  final String phoneNumber;

  User({required this.name, required this.email, required this.password, required this.phoneNumber});
}