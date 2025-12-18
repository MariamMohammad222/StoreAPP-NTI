import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/product.dart';
import 'package:flutter_application_1/widgets/cart.dart';

class Filtirbycategory extends StatefulWidget {
     Filtirbycategory({super.key, required this.categoryName});
  final String categoryName;


  @override
  State<Filtirbycategory> createState() => _FiltirbycategoryState();
}

class _FiltirbycategoryState extends State<Filtirbycategory> {
  final dio=Dio();
  List<dynamic> productsdata=[];

Future<List<dynamic>> getproductsbycategory() async {
  try {
    Response response =
        await dio.get("https://dummyjson.com/products/category/${widget.categoryName}");

       
      
      
     setState(() {
       productsdata = response.data['products'];
     });
    
  } catch (e) {
    print(e);
  }
  return productsdata; 
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.categoryName,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder(
                    future: getproductsbycategory(),
                    builder: (context, snapshot) {
                    if (snapshot.hasData) {
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 10,
                             childAspectRatio: 0.65,
                          ),
                          itemCount: productsdata.length,
                          itemBuilder: (context, index) {
                            return cart(
                              name: productsdata[index]['title'],
                              image: productsdata[index]['thumbnail'],
                              price: productsdata[index]['price'],
                            );
                          },
                        );
                      } 
                      
                      else if(snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      else if (productsdata.isEmpty) {
                        return const Center(child: Text('No products found.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))); 
                      }
                       else {
                        return const SizedBox.shrink();
                      }
                    }
                  ),
      ),
    );
  }
}