import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/widget2.dart';

class Profile2 extends StatelessWidget {
  Profile2({super.key});
  List<Widget2> list = [
    Widget2(
      icon: Icons.favorite,
      text1: "Favorites",
      icon2: Icons.arrow_forward,
    ),

    Widget2(
      icon: Icons.download_done_outlined,
      text1: 'Downloads',
      icon2: Icons.arrow_forward,
    ),
    Widget2(
      icon: Icons.language,
      text1: 'Language',
      icon2: Icons.arrow_forward,
    ),

    Widget2(
      icon: Icons.location_city,
      text1: 'Location',
      icon2: Icons.arrow_forward,
    ),
    //
    Widget2(
      icon: Icons.subscriptions,
      text1: 'Subscriptions',
      icon2: Icons.arrow_forward,
    ),

    Widget2(
      icon: Icons.display_settings,
      text1: 'display',
      icon2: Icons.arrow_forward,
    ),
    Widget2(
      icon: Icons.delete,
      text1: 'Clear Cache',
      icon2: Icons.arrow_forward,
    ),

    Widget2(
      icon: Icons.history,
      text1: 'clear history',
      icon2: Icons.arrow_forward,
    ),

    Widget2(icon: Icons.logout, text1: ' Log out', icon2: Icons.arrow_forward),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),

        title: Center(
          child: Text(
            "My Profile",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.black),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),

        child: Center(
          
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: 81,
                        width: 81,
            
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
                      SizedBox(width: 10),
            
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "mariam Mohamed",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "mariam@gmail.com",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 13),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(78, 35),
                              backgroundColor: Color(0xFF3592E7),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              "Edit Profile",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                 
                  child: ListView.builder(
                    //prototypeItem: Divider(height: 1, color: Colors.black),

                    itemBuilder: (context, index) {
                   if (index == 2 || index == 6) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Divider(
          thickness: 1,
          color: Colors.black,
        ),
      );
    }

    // غير كده → رجّعي العنصر اللي في الليست
    return list[index];
  },
                  
                  
                  
                   itemCount: list.length
                  
                  ),
                   
                ),
              ],
            ),
          ),
        ),
      
    );
  }
}
