import 'package:assessment2/Models/authmodel.dart';
import 'package:dio/dio.dart';

class Authservice {
  Dio dio = Dio();

  Future<Authmodel> signUp({required String name, required String email, required String password, required String phoneNumber})async{
    Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
    data: {
      name : "name",
      email : "email",
      password : "password",
      phoneNumber : "phoneNumber"
    }
    );
    return Authmodel.fromJson(response.data);
  }

  Future<Authmodel> signIn({required String email, required String password})async{
    Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
    data: {
      email : "email",
      password : "password",
    }
    );
    return Authmodel.fromJson(response.data);
  }
}