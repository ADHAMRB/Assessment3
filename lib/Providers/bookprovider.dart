import 'package:assessment2/Models/bookmodel.dart';
import 'package:assessment2/Services/bookservice.dart';
import 'package:flutter/widgets.dart';

class Bookprovider extends ChangeNotifier{
  Bookmodel? bookmodel;
  Future<void> getallbooks()async{
    bookmodel = await Bookservice().getallbooks();
  }

  Future<void> getonebook({required int id})async{
    bookmodel = await Bookservice().getonebook(id: id);
  }
}