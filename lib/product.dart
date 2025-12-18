import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/filtirbyCategory.dart';
import 'package:flutter_application_1/models/cartmodel.dart';
import 'package:flutter_application_1/widgets/cart.dart';

class Product extends StatefulWidget {
  const Product({super.key});

  @override
  State<Product> createState() => _ProductState();
}
  
  
  final dio=Dio();
  List<dynamic> category=[];
  List<dynamic> productsdata=[];
  late Future<List<dynamic>> productsFuture;
 
class _ProductState extends State<Product> {

  void initState() {
    getallcategories();
    
    super.initState();
  } 
 Future<List<dynamic>> getallproducts() async {
  Response response = await dio.get("https://dummyjson.com/products");
  
  Map<String, dynamic> data = response.data;
  productsdata = data['products'];


 setState(() {
   
 });
  return productsdata;
}

Future<List<dynamic>> getallcategories() async {


  try {
    Response response =
        await dio.get("https://dummyjson.com/products/categories");

    category = response.data;
    setState(() {
      
    });
  } catch (e) {
    print(e);
  }
  return category;
}

Future<List<dynamic>> getproductsbycategory(String category) async {
  try {
    Response response =
        await dio.get("https://dummyjson.com/products/category/$category");

       
      
      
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
  backgroundColor: Colors.white,
  elevation: 0,
  leading: Padding(
    padding: const EdgeInsets.all(8),
    child: Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFF8F7F7),
      ),
      child: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: const Icon(Icons.arrow_back, color: Colors.black),
      ),
    ),
  ),

  title: const Text(
    "Product",
    style: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),

  centerTitle: true,
)
,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              ),
              SizedBox(height: 10,),
              SizedBox(height:  60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: category.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                    
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: Colors.grey),
                      ),
                    ),
                    onPressed: () {
                     Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Filtirbycategory(categoryName: category[index]['name'],),
                        ),
                      );
                                  
                    },
                    child: Text(category[index]['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  ),
                );
              }),
              ),      
             
              FutureBuilder(
                future: getallproducts(),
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
                    return const Center(child: Text('No products found.')); 
                  }
                   else {
                    return const SizedBox.shrink();
                  }
                }
              ),
            ],
          ),
        ),
      ),
                  
        
    );
  }
}