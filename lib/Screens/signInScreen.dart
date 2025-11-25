import 'package:assessment2/Providers/authprovider.dart';
import 'package:assessment2/Screens/homescreen.dart';
import 'package:assessment2/Widgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignInscreen extends StatelessWidget {
  final _key = GlobalKey<FormState>();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  SignInscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign "),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Textwidget(
                hint: "Enter your Email",
                controller: emailcontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  return null;
                },
                icon: Icon(Icons.email),
              ),

              Textwidget(
                hint: "Enter your Password",
                controller: passwordcontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is required";
                  }
                  return null;
                },
                icon: Icon(Icons.lock),
              ),

              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => Homescreen()),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(prov.signinmodel!.message),
                        backgroundColor: Colors.green,
                      ),
                    );
                    prov.signIn(email: emailcontroller.text, password: passwordcontroller.text);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(prov.signinmodel!.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                child: Text("Sign Up"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInscreen()),
                  );
                },
                child: Text("Already have an account?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
