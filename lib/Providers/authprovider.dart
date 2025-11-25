import 'package:assessment2/Models/authmodel.dart';
import 'package:assessment2/Services/authservice.dart';
import 'package:flutter/material.dart';

class Authprovider extends ChangeNotifier{
  Authmodel? signupmodel;
  Authmodel? signinmodel;
  
  
  Future<void> signUp({required String name, required String email, required String password, required String phoneNumber})async{
    signupmodel = await Authservice().signUp(name: name, email: email, password: password, phoneNumber: phoneNumber);
  }
  Future<void> signIn({required String email, required String password})async{
    signinmodel = await Authservice().signIn(email: email, password: password);
  }

}