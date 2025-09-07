import 'package:flutter/material.dart';

class Button1 extends StatelessWidget {
  String title;
   final Color btcolor ;
  final VoidCallback onpress;

   Button1({super.key ,required this.title, this.btcolor=  const Color(0xffa5a5a5),required this.onpress});

  @override
  Widget build(BuildContext context) {
    return  InkWell( onTap: onpress,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: btcolor,
          shape: BoxShape.circle,
        ),
        child: Center(child: Text(title,style: TextStyle(fontSize: 18,color: Colors.black),)),
      ),
    );
  }
}
