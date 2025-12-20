import 'package:flutter/material.dart';
import 'package:flutter_application_1/details.Product.dart';
import 'package:flutter_application_1/models/cartmodel.dart';

class cart extends StatelessWidget {
   cart({
    Key? key,
   required this.productmodel});
   
    
    final Productmodel productmodel ;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailsOfProducts(productmodel: productmodel,)));  
          
        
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
                             Image.network( productmodel.image!  ,fit: BoxFit.fill ,width: double.infinity,height:150,),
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
                                         Text(productmodel.name!,style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                                         Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(productmodel.price.toString(), style: TextStyle(fontSize: 14 , fontWeight: FontWeight.w600),),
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