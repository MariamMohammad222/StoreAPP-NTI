import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/SignUP.dart';
import 'package:flutter_application_1/product.dart';
import 'package:flutter_application_1/validators.dart';
import 'package:flutter_application_1/widgets/textFormfield.dart';
import 'package:flutter_svg/svg.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
final dio=Dio();
Future<void> loginn() async {
  try {
    Response response = await dio.post(
      "https://accessories-eshop.runasp.net/api/auth/login",
      data: {

        "email": emailController.text,
      "password": passwordController.text

      },
    );
    print(response.data);
  } catch (e) {
    print(e);
  }
}
class _LoginState extends State<Login> {
  bool _isObscure = true;
  bool isChecked = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 29),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                Text(
                  "Create an account",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Connect with your friends today!",
                  style: TextStyle(
                    color: Color(0xFF999EA1),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            
                SizedBox(height: 40),
                Textformfieldd(

                  controller: emailController,
                   validator: (value) => Validator.validateEmail(value!),
            
                  text1: 'Email Address',
                  text2: 'enter your email address',
                  color: Color(0xFF4E0189),
                  color2: Color(0xFFC6C6C6),
                  width: 359,
                  height: 45,
                  color3: Color(0xFFC6C6C6),
                ),
               
             
            
                Textformfieldd(
                  validator: (value) => Validator.validatePassword(value!),
                  text1: 'Password',
                  text2: 'enter your password',
                  color: Color(0xFF4E0189),
                  color2: Color(0xFFC6C6C6),
            
                  width: 359,
                  height: 45,
                  color3: Color(0xFFC6C6C6),
            
                  suffixIcon: IconButton(
                    icon: Icon(
                      size: 30,
                      color: Colors.black,
                      _isObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                  obscureText: _isObscure,
                  controller: passwordController,
                ),
            
                SizedBox(height: 20),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
            
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:[ Checkbox(value: isChecked,
                                       hoverColor: Color(0xFFC6C6C6),
                                       focusColor: Color(0xFFC6C6C6),
                                       fillColor: MaterialStateProperty.all(Color.fromARGB(255, 230, 230, 230)),
                                       // activeColor: Colors.white,
                      checkColor: Colors.black,
                      side: BorderSide(color: Color.fromARGB(255, 176, 176, 176),width: 2),
                      
                      
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      }),
                      GestureDetector(
                        child: Text(
                        "Remember me",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                                          ),
                      ),
                    
                  ],
                ),
                    
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Color(0xFFFB344F),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
            
                
                
                ElevatedButton(onPressed: (){
                  if(_formKey.currentState!.validate()){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Product(),));
                     loginn();
                  }
                  print(emailController.text);
                  print(passwordController.text);
                 
                }, 
                style: ButtonStyle(
                  maximumSize: MaterialStateProperty.all<Size>(Size(359, 50)),
                  backgroundColor: MaterialStateProperty.all(Color(0xFF4E0189)),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                 
                 
                  child: Center(
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   
                       Expanded(
                         child: Divider(
                          color: Color(0xFFC6C6C6),
                          thickness: 2,
                          
                          height: 2,
                                             ),
                       ),
                       SizedBox(width: 10),
                    
                    Text(
                      "OR with",
                      style: TextStyle(
                        color: Color(0xFFC6C6C6),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: Divider(
                        color: Color(0xFFC6C6C6),
                        thickness: 2,  
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
            
            
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Color(0xFFC6C6C6),
                              width: 2
                            )
                            ),
                          width: 158,
                          height: 45,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:[ SvgPicture.asset(
                              "assets/iconmonstr-github-1 1.svg",
                              width: 25,
                              height: 25,
                            )
                            ,
                            SizedBox(width: 20),
                            Text(
                              "GitHub",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                              
                            ),
                            SizedBox(width: 20),
                           
                            ]
                          ),
                        ),
                        SizedBox(width: 20),
                         Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Color(0xFFC6C6C6),
                              width: 2
                            )
                            ),
                          width: 158,
                          height: 45,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:[ SvgPicture.asset(
                              "assets/gitlab-seeklogo.com 1.svg",
                              width: 25,
                              height: 25,
                            )
                            ,
                            SizedBox(width: 20),
                            Text(
                              "Gitlab",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                              
                            ),
                            SizedBox(width: 20),
                           
                            ]
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        color: Color(0xFFC6C6C6),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                       Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                      },
                      child: Text(
                        "sign up",
                        style: TextStyle(
                          color: Color(0xFF4E0189),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
            
            
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}