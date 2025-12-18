import 'package:flutter/material.dart';

class container extends StatelessWidget {
    
   container({required this.icon ,required this.text1,required this.text2});
   IconData? icon;
   String ?text1;
   String ?text2;
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15 ,vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.blue),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Text(
                text2 ?? "Name",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
                Text(
                text1 ?? "Name",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
            ],
          ),
       
          
          
        ],
      ),
    );
  }
}
