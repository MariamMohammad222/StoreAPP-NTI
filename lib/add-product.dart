import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/textFormfield.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}
TextEditingController productNameController = TextEditingController();
class _AddProductState extends State<AddProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children:  [
              Center(
                child: Text('Add Product Screen'),
              ),
          
              SizedBox(height: 20),
             Textformfieldd(
          
              text1: "Product Name",
              text2: "Enter Product Name",
              color3: Color(0xFFC6C6C6),
              color: Colors.black,
              color2: Color(0xFFC6C6C6),
              width: 300,
              height: 50,
              controller: productNameController,
          
             ),
              SizedBox(height: 20),
              Textformfieldd(
                color3: Color(0xFFC6C6C6),
                text1: 'product disc', text2: 'Enter product disc',
              
              color: Colors.black,
              color2: Colors.grey,),
              SizedBox(height: 20),
              Textformfieldd(
                color3: Color(0xFFC6C6C6),
                text1: 'product price', text2: 'Enter product price',  
              
              color: Colors.black,
              color2: Colors.grey,
              keyboardType: TextInputType.number,
              ),
            SizedBox(height: 20),
            Textformfieldd(
              color3: Color(0xFFC6C6C6),
              text1: 'product image url', text2: 'Enter product image url', 
            
              color: Colors.black,
              color2: Colors.grey,
              ),
             SizedBox(height: 20),
             Textformfieldd(
              color3: Color(0xFFC6C6C6),
              text1: 'product stock', text2: 'Enter product stock',
             
              color: Colors.black,
              color2: Colors.grey,
              keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Handle add product logic here
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: Text('Add Product'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}