import 'package:assessment2/Providers/authprovider.dart';
import 'package:assessment2/Screens/SignInScreen.dart';
import 'package:assessment2/Widgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationPage extends StatelessWidget {
  final _key = GlobalKey<FormState>();
  final namecontroller = TextEditingController();
  final phonecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<Authprovider>(context,listen: false );
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Form(
        key: _key,
        child: Column(
          children: [
            Textwidget(hint: "Enter your Email", controller: emailcontroller, validator: 
            (value){
              if(value == null || value.isEmpty){
                return "Email is required";
              }
              return null;
            },
            icon: Icon(Icons.email),
            ),
            Textwidget(hint: "Enter your Name", controller: namecontroller, validator: 
            (value){
              if(value == null || value.isEmpty){
                return "Name is required";
              }
              return null;
            },
            icon: Icon(Icons.person),
            
            ),
            Textwidget(hint: "Enter your Password", controller: passwordcontroller, validator: 
            (value){
              if(value == null || value.isEmpty){
                return "Password is required";
              }
              return null;
            },
            icon: Icon(Icons.lock),
            ),
            Textwidget(hint: "Enter your Phone", controller: phonecontroller, validator: 
            (value){
              if(value == null || value.isEmpty){
                return "Phone is required";
              }
              return null;
            },
            icon: Icon(Icons.phone),
            ),
            ElevatedButton(onPressed: ()async{
              if(_key.currentState!.validate()){
              Navigator.push(context, MaterialPageRoute(builder: (builder) => SignInscreen()));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
              Text(prov.signupmodel!.message),
              backgroundColor: Colors.green,
              ),
              );
              prov.signUp(name: namecontroller.text, email: emailcontroller.text, password: passwordcontroller.text, phoneNumber: phonecontroller.text);
            }else{
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
              Text(prov.signupmodel!.message),
              backgroundColor: Colors.red,
              ));
            }
              
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal), 
            child: 
            Text("Sign Up"),
            
            ),
            TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => RegistrationPage()));
            }, child: Text("Don't have an account?"))
            
          ],
        ),
      ),
    );
  }
}