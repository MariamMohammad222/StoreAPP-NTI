import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3F51B5),
        title:  Center(
          child: Text(
                  'Profile card',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ),
      ),
      backgroundColor: Color(0xFF3F51B5),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
               
            
                SizedBox(height: 30.h),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Color(0xFFC5CAE6),
                    ),
            
                    // color: Color(0xFFC5CAE6),
                   
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        ClipOval(
                          child: Container(
                            decoration: BoxDecoration(
                              //  borderRadius: BorderRadius.circular(100),
                              // shape: BoxShape.circle
                            ),
                            child: Image.asset(
                              fit: BoxFit.cover,
                              height: 100.h,
                              width: 100.w,
                              "assets/WhatsApp Image 2025-10-19 at 01.25.02_2466e10f.jpg",
                            ),
                          ),
                        ),
            
                       // SizedBox(height: 22.h),
                        container(
                          icon: Icons.person,
                          text2: 'name',
                          text1: 'Maraim',
                        ),
            
                      //  SizedBox(height: 5.h),
                        container(
                          icon: Icons.calendar_month,
                          text2: 'Age',
                          text1: '22',
                        ),
            
                       // SizedBox(height: 5.h),
                        container(
                          icon: Icons.school,
                          text2: 'graduated',
                          text1: 'Yes',
                        ),
                     //   SizedBox(height: 5.h),
                        container(
                          icon: Icons.location_on,
                          text2: 'location',
                          text1: 'Damietta',
                        ),
                     //   SizedBox(height: 5.h),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            container(
                              icon: Icons.inbox,
                              text2: 'Linkedin profile',
                              text1: 'https://www.linkedin.com/',
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue, 
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                   20,
                                  )
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                )
                              ),
                              child: Text(
                                "Edit",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
            
                       // SizedBox(height: 5.h),
                        container(
                          icon: Icons.badge_outlined,
                          text2: 'Job title',
                          text1: 'Flutter developer',
                        ),
                        SizedBox(height: 5.h),
                        container(
                          icon: Icons.email,
                          text2: 'Email',
                          text1: 'D4FqH@example.com',
                        ),
                        SizedBox(height: 5.h),
                        container(
                          icon: Icons.phone,
                          text2: 'Phone',
                          text1: '0111111111',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
