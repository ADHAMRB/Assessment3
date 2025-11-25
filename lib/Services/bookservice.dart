import 'package:assessment2/Models/bookmodel.dart';
import 'package:dio/dio.dart';

class Bookservice {
  Dio dio = Dio();
  Future<Bookmodel> getallbooks()async{
    Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
    return Bookmodel.fromJson(response.data);
  }

  Future<Bookmodel> getonebook({required int id})async{
    Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByID/{$id}");
    return Bookmodel.fromJson(response.data);
  }
}

