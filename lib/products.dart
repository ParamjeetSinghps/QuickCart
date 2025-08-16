// import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';


class Products extends StatelessWidget {
  final String categoryName;
  final List<Map<String, String>> categoryProducts;
  const Products({required this.categoryName, required this.categoryProducts, super.key});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
      ),
      body:Center(
        child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                shrinkWrap: true, // Important to make it work inside a Column
                physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing:10 ,
                childAspectRatio: 0.8,
              ),
                  itemCount: categoryProducts.length,
                  itemBuilder: (context, index) {
                    final product = categoryProducts[index];
                    return buildProducts(context ,product['imagePath']!, product['name']! , product['details']!  );
                  },
              ),
            ),

        ),
      )
    );
  }
  Widget buildProducts( BuildContext context ,String imagePath , String name , String details, ){
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
              child: ClipRect(
                child: Image.asset(
                  imagePath ,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),

          )
          ),
          Padding(
            padding: const EdgeInsets.all(0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.center,
               spacing: 5,
               children: [
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Text(name ,style: TextStyle(fontSize: 14 , fontWeight: FontWeight.bold),

                   ),

                 ),
                ]

            ),
          ),
          Row(
            // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            spacing: 5,
            children: [
              ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue , foregroundColor: Colors.white ,),
                  onPressed: (){

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name added to cart')

                      ),
                    );
                    // print('$productName added to cart');
                  }, child: const Text("Add", style: TextStyle(
                  fontWeight: FontWeight.bold ,
                  fontSize: 8,
                  color: Colors.white
              ),
              )
              ),

              ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue , foregroundColor: Colors.white ,),
                  onPressed: (){
                    showDialog(context: context,
                        builder: (BuildContext context){
                         return AlertDialog(
                           title: Text(name),
                           content: SingleChildScrollView(
                             child: Column(
                               mainAxisSize: MainAxisSize.min,
                               mainAxisAlignment: MainAxisAlignment.center,

                               children: [
                                 Image.asset(imagePath, fit: BoxFit.cover),
                                 const SizedBox(height:10),
                                 Text(details , style: TextStyle(fontSize: 14),),
                               ],
                             ),
                           ) ,
                           actions: [
                             TextButton(
                               onPressed: () {
                                 Navigator.of(context).pop();
                               },
                               child: const Text('Close'),
                             ),


                           ],
                         );
                        }
                        );
                  }, child: Text("Details", style: TextStyle(
                  fontWeight: FontWeight.bold ,
                  fontSize: 8,
                  color: Colors.white
              ),
              )
              ),
              const SizedBox(height: 8),
            ],
          ),


        ],
      ),
    );
  }

}
