import 'package:assessment2/Providers/authprovider.dart';
import 'package:assessment2/Providers/bookprovider.dart';
import 'package:assessment2/Screens/registration.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: 
    [
      ChangeNotifierProvider(create: (create) => Authprovider()),
      ChangeNotifierProvider(create: (create) => Bookprovider())
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,      
      home: RegistrationPage()
    ),
    );
  }
}

