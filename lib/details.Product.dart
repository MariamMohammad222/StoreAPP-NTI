import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/cartmodel.dart';

class DetailsOfProducts extends StatelessWidget {
   DetailsOfProducts({super.key, required this.productmodel});

   final Productmodel productmodel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
            Stack(
              children:[ Image.network(productmodel.image!,
              width: double.infinity,
             // height: double.infinity*0.5,
              fit: BoxFit.cover,),
              Positioned(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                
                  
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 119, 119, 119),
                   borderRadius: BorderRadius.circular(30),),
                  child: IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white,),)),
                  
                 Container(
                
                  
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 119, 119, 119),
                    borderRadius: BorderRadius.circular(30),),
                  child: IconButton(onPressed: (){}, icon: Icon(Icons.favorite,color: Colors.red,),)), 
                ]),
              )
              ),
              
               
              ]
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 
                   Column(
                     children: [
                       Text( productmodel.name!,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                       Row(
                        children: [
                          Icon(Icons.star,color: Colors.yellow,),
                          Text('4.5',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,color: Colors.black),),
                          SizedBox(width: 10,),
                          Text('(20 reviews)',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,color: Colors.grey),),
                        ],
                       )
                     ],
                   ),
                  
                   Text('\$${productmodel.price}',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        
                  
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.only(left:20.0),
                child: Text('Description',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18,color: Colors.black),),
            ),
            Padding(
              padding: const EdgeInsets.only(left:20.0),
              child: Text('Culpa aliquam consequuntur veritatis at consequuntur praesentium beatae temporibus nobis. Velit dolorem facilis neque autem. Itaque voluptatem expedita qui eveniet id veritatis eaque. Blanditiis quia placeat nemo. Nobis laudantium nesciunt perspiciatis sit eligendi.',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,color: Colors.grey ),textAlign: TextAlign.left,),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(20.0), 
              child:Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(onPressed: (){},  child: Text('Add to Cart',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18,color: Colors.white),),style: ElevatedButton.styleFrom(
                    fixedSize:Size(200, 50),
                    backgroundColor: Colors.blue)
                    
                    ,
                    ),
                    Icon(Icons.shopping_cart_outlined,color: Colors.black87,size: 30,)
                ],
              ),
            ),
            SizedBox(height: 20   )
           
          ],
        ),
      ),
    );
  }
}