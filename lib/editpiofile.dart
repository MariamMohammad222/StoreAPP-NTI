import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/container.dart';
import 'package:flutter_application_1/widgets/textFormfield.dart';

class Editpiofile extends StatelessWidget {
  const Editpiofile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Image.asset(
                    height: 203,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    "assets/Rectangle 39.png",
                  ),
                  Positioned(
                    left: 265,
                    child: Image.asset("assets/Ellipse 7.png"),
                  ),

                  Positioned(
                    top: 149,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 30,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top:0,
                    left: 155,
                    child: Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        // color: Colors.white,
                        //  borderRadius: BorderRadius.circular(75),
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/WhatsApp Image 2025-10-19 at 01.25.02_2466e10f.jpg",
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Edit Profile",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  SizedBox(height: 4),
                  Textformfieldd(text1: "First Name", text2: "mariam"),
                  Textformfieldd(text1: 'Last name', text2: 'mohamed'),
                  Textformfieldd(text1: 'Username', text2: '@mariam'),
                  Textformfieldd(text1: 'Email', text2: 'mariam@.com'),
                  Textformfieldd(text1: 'Phone', text2: '01234567890'),
                  Textformfieldd(
                    text1: 'Gender',
                    text2: 'male',
                    icon: Icons.arrow_drop_down,
                  ),
                  Textformfieldd(
                    text1: 'Birthday',
                    text2: '1999',
                    icon: Icons.arrow_drop_down,
                  ),

                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: 300,
                      height: 45,

                      //color: Colors.blueAccent,
                      child: ElevatedButton(
                        
                        onPressed: () {},
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Spacer(flex: 2),
                            Text(
                              "change password",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            Spacer(flex: 1),
                            Icon(Icons.lock, color: Colors.white),
                            Spacer(flex: 1),
                          ],
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3F51B5),
                          
                        ),
                      ),
                    ),
                  ),

                  //  MyTextFormField(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
