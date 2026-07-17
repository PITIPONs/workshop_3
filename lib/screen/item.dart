import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/foodmenu.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  Color getColorByType(String type) {
    switch (type) {
      case "ต้ม":
        return Colors.green;
      case "สุขภาพ":
        return Colors.lightGreen;
      case "สเต็ก":
        return Colors.orange;
      case "ทำสำเร็จ":
        return Colors.redAccent;
      case "ก๋วยเตี๋ยว":
        return Colors.pinkAccent;
      default:
        return Colors.amberAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: emp.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: getColorByType(emp[index].type),
          ), // BoxDecoration
          margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
          padding: const EdgeInsets.all(30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emp[index].name,
                    style: GoogleFonts.itim(
                      textStyle: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ), // TextStyle
                  ), // Text
                  Text(
                    "ประเภทอาหาร : ${emp[index].type}",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ), // Text
                  Text(
                    "ราคา : ${emp[index].price} บาท",
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ), // Text
                ],
              ), // Column
              Image.asset(
                emp[index].foodpic.image,
                width: 100,
                height: 100,
              ), // Image.asset
            ],
          ), // Row
        ); // Container
      },
    ); // ListView.builder
  }
}