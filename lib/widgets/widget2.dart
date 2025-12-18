import 'package:flutter/material.dart';

class Widget2 extends StatelessWidget {
   Widget2({required this.icon,required this.text1,required this.icon2});
  IconData  icon;
  String text1;
  IconData icon2;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          
          Icon(icon, size: 25, color: Colors.black,),
         // SizedBox(width: ,),
          Text (text1, style: TextStyle(fontSize: 15, color: Colors.black),),
           SizedBox(width: 100,),
          Icon(icon2, size: 15, color: Colors.black,)
        ],
      ),
    );
  }
}