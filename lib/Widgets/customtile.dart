import 'package:flutter/material.dart';

class Customtile extends StatelessWidget {
  final int id;
  final String imageUrl;
  final double price;
  final double rate;
  const Customtile({super.key,
  required this.id,
  required this.imageUrl,
  required this.price,
  required this.rate});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage:NetworkImage(imageUrl),
          ),
          Text("$id"),
          Column(
            children: [
              Text("$price"),
              Text("$rate")
            ],
          )
        ],
      ),
    );
  }
}