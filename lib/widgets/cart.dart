import 'package:flutter/material.dart';
import 'package:flutter_application_1/details.Product.dart';
import 'package:flutter_application_1/models/cartmodel.dart';

class cart extends StatelessWidget {
   cart({
    Key? key,
    required this.name, 
    required this.image,
    required this.price,});
   
    String name;
  String image;
  double price;
    
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailsOfProducts(productmodel: Productmodel(name: name, image: image, price: price.toString(),),
          
        )));
      },
      child: Card(
                 
               
               
            
             child : Padding(
                  padding: const EdgeInsets.all(0),
                  child: 
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       
                         
                          Stack(children: [
                             Image.network( image   ,fit: BoxFit.fill ,width: double.infinity,height:150,),
                             Positioned(
                               top: 10,
                               right: 5,
                               child: Icon(Icons.favorite , color: Colors.white,),
                             )]),
                          SizedBox(height: 3,),
                              
                               
                                 Padding(
                                   padding: const EdgeInsets.all(10.0),
                                   
                                     child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                         Text(name,style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                                         Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(price.toString() , style: TextStyle(fontSize: 14 , fontWeight: FontWeight.w600),),
                                        Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: Colors.purple
                                          ),
                                          child:  Icon(Icons.add , color: Colors.white,),)
                                      ],
                                       ),
                                      ],
                                     ),
                                   ),
                                 
                                 
                              
                          
                            
                            ],
                          ),
                  ),
                ),
    );
                  
  }
}