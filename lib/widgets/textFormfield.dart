import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/container.dart';

class Textformfieldd extends StatelessWidget {
   Textformfieldd({required this.text1,required this.text2,this.icon,this.color,this.color2,this.width,this.height ,this.controller ,this.validator,this.obscureText,this.color3 ,this.suffixIcon, this.keyboardType} );
   String ?text1;
   String ?text2;
   IconData ?icon;
   Color ?color;
   Color ?color2;
   Color ?color3;
   double ?width;
   double ?height;
   TextInputType? keyboardType;
   TextEditingController? controller;
   String? Function(String?)? validator;
   bool ?obscureText;
  Widget? suffixIcon;
   

  @override
  Widget build(BuildContext context) {
    return 
      //padding: const EdgeInsets.symmetric(horizontal: 20 ),
       Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(text1 ?? "Name",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400 ,color: color),),
          TextFormField(
            keyboardType: keyboardType,
            
            obscuringCharacter: "*",
            controller: controller,
            validator: validator,
            obscureText: obscureText ?? false,
          
            decoration:  InputDecoration(
              suffixIcon: suffixIcon,
        
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  width: 2,
                  
                  color: color2 ?? Colors.black),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                
                borderSide: BorderSide(
                  
                  width: 2,
                  
                  color: Colors.blue),
              ),
              
              border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  width: 2,
                  
                  color:color2 ?? Colors.black),
              ),
             
              hintText: text2 ?? "Name",
              hintStyle: TextStyle(color: color3 ?? Colors.black, fontSize: 15, fontWeight: FontWeight.w600),
            
            ),
          ),
        
        SizedBox(height: 10,)
        ]
      
    );
  }
}