import 'package:flutter/material.dart';

import 'package:flutter_application_1/SignUP.dart';
import 'package:flutter_application_1/add-product.dart';

import 'package:flutter_application_1/details.Product.dart';
import 'package:flutter_application_1/editpiofile.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/models/cartmodel.dart';
import 'package:flutter_application_1/product.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_application_1/profile2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
     return ScreenUtilInit(
      designSize: const Size(375, 812), 
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          
          debugShowCheckedModeBanner: false,
          home: AddProduct(),
        );
      },
    );
  }
}