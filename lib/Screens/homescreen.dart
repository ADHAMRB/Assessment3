import 'package:assessment2/Providers/authprovider.dart';
import 'package:assessment2/Providers/bookprovider.dart';
import 'package:assessment2/Widgets/customtile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<Bookprovider>(context, listen: false);
    var prov2 = Provider.of<Authprovider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text("Hi ${prov2.signinmodel!.user.name}"),
        leading: Icon(Icons.search),
      ),
      body: SafeArea( 
        child: Column(
          children: [
            Consumer<Bookprovider>(
              builder: (context, value, child) {
                if(value.bookmodel!.books.isEmpty){
                  prov.getallbooks();
                  return Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
              itemCount: prov.bookmodel!.books.length,
              itemBuilder: (context, index) {
                var books = prov.bookmodel!.books[index];
                return Customtile(
                id: books["id"], 
                imageUrl: books["imageUrl"], 
                price: books["price"], 
                rate: books["rate"]);
                
              },
              
                );
                
              } ,
               
            
            ),
            
            
            
          ],
        ),
      )
      );
    
  }
}