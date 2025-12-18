import 'package:flutter/material.dart';
import 'package:flutter_application_1/validators.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class Phone extends StatelessWidget {
  const Phone({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
                      
           validator:(value) => Validator.validatePhoneNumber(value!),

            decoration: InputDecoration(
              isDense: true,
             contentPadding: EdgeInsets.all(15),
          
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(10),
                
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Color(0xFFC6C6C6),width: 2),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
          color: Color(0xFFD9D9D9),
          width: 2,
                ),
              ),
            ),
          
           
          );
          
  }
}