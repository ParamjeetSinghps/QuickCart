import 'package:electronics/products.dart';
import 'package:electronics/splashscreen.dart';
import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        actions: [
          Icon(Icons.person ,color: Colors.white,),
          Icon(Icons.shopping_cart ,color: Colors.white,),
        ],
      ),
      drawer: Drawer(
        child: ListView(
         padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            DrawerHeader(

              decoration: BoxDecoration(
                color: Colors.lightBlueAccent,
                shape: BoxShape.rectangle,

              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Welcome, User!',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'prince@gmail.com',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            // Drawer Options
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Home Screen
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Products'),
              onTap: () {
                Navigator.pop(context);

              },
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Sale'),
              onTap: () {
                Navigator.pop(context);

              },
            ),
            SizedBox(height:270),
            // const Spacer(),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Handle Logout
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/banner.png')) ,


                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 280),
                child: Text("Categories" , style: TextStyle(fontSize: 17 , fontWeight: FontWeight.bold),),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Products(
                              categoryName: "Mobiles",
                              categoryProducts: [
                                {'imagePath': 'assets/images/iphone.png',
                                  'name': 'Iphone 14' ,
                                  'details' : """A high-quality smartphone.
                                  \nPrice: 80000/-
                                  \nStorage :25GB / 512GB 
                                  \nDisplay : stunning AMOLED display"""
                                },
                                {'imagePath': 'assets/images/Oneplus.png',
                                  'name': 'Oneplus 12',
                                  'details': """Description: The fastest OnePlus yet, with flagship features at an unbeatable price .
                                  \nPrice: Rs. 50000/-
                                  \n RAM: 16GB
                                  \nStorage: 256GB / 512GB
                                  \nBattery: 5000mAh
                                  \nDisplay: Fluid AMOLED 6.7 inches"""

                                },
                                { 'imagePath': 'assets/images/samsungs24.png',
                                  'name': 'Samsung s24',
                                  'details' : 'Description: A flagship with exceptional camera zoom and stylus support.\n - RAM: 12GB \n - Storage: 256GB / 512GB / 1TB \n - Battery: 5000mAh \n -Display: Dynamic AMOLED 6.8 inches'
                                },
                                {'imagePath': 'assets/images/moto.png', 'name': 'Motorolla',
                                  'details': """Description: Curved-edge display with top-notch hardware and stock Android experience.\n
                                  Price: Rs. 30000/-\n
                                  RAM: 8GB\n
                                  Storage: 128GB / 256GB \n
                                  Battery: 5000mAh\n
                                  Display: pOLD 6.67 inches"""

                                },
                                {'imagePath': 'assets/images/Realme.png', 'name': 'Realme',
                                  'details': """Description:  High performance and gaming-centric smartphone for enthusiasts.
                                  \nPrice: Rs. 36000/-
                                  \n RAM: 8GB
                                  \nStorage: 256GB / 512GB
                                  \nBattery: 5000mAh
                                  \nDisplay: AMOLED 6.74 inches"""
                                },
                                {'imagePath': 'assets/images/nothing.png', 'name': 'Nothing',
                                  'details': """Description: The fastest indian selling mobile yet, with flagship features at an unbeatable price .
                                  \nPrice: Rs. 25000/-
                                  \n RAM: 16GB / 8GB 
                                  \nStorage:  128GB /256GB / 512GB
                                  \nBattery: 5000mAh
                                  \nDisplay: Fluid AMOLED 6.7 inches"""
                                },
                                {'imagePath': 'assets/images/iphone.png',
                                  'name': 'Iphone 15' ,
                                  'details' : """A high-quality smartphone.
                                  \nPrice: 90000/-
                                  \nStorage :25GB / 512GB / 1TB
                                  \nDisplay : stunning AMOLED display"""
                                },
                                {'imagePath': 'assets/images/Oneplus.png',
                                  'name': 'Oneplus 12',
                                  'details': """Description: The fastest OnePlus yet, with flagship features at an unbeatable price .
                                  \nPrice: Rs. 50000/-
                                  \n RAM: 16GB
                                  \nStorage: 256GB / 512GB
                                  \nBattery: 5000mAh
                                  \nDisplay: Fluid AMOLED 6.7 inches"""

                                },

                              ],
                            ),
                          ),
                        );
                      },
                      child: buildCategories('assets/images/smartphones.png', "Mobiles"),
                    ),

                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Products(
                          categoryName: "Laptops",
                          categoryProducts: [
                            {'imagePath': 'assets/images/iphone.png',
                              'name': 'Iphone 14' ,
                              'details' : 'A high-quality smartphone with 128GB storage, 5G support, and a stunning AMOLED display'
                            },
                            // {'imagePath': 'assets/images/moto.png', 'name': 'MacBook Pro'},
                            // {'imagePath': 'assets/images/Realme.png', 'name': 'Dell XPS'},
                            // {'imagePath': 'assets/images/samsungs24.png', 'name': 'HP Spectre'},
                          ],

                        )
                        )
                        );
                      },
                        child: buildCategories('assets/images/Laptops.png', "Laptops")
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>
                            Products(categoryName: "Cameras", categoryProducts: [
                              // {'imagePath': 'assets/images/sony.png', 'name': 'Sony'},
                              {'imagePath': 'assets/images/canon.png',
                                'name': 'Canon' ,
                                'details': """ Canon EOS R5
                                \nDescription: A professional-grade mirrorless camera with unparalleled image quality.\nResolution: 45MP\nSensor: Full-frame CMOS\nVideo: 8K UHD @ 30fps \nISO Range: 100-51200 (expandable)\nLens Mount: RF mount
                                """
                              },
                              {'imagePath': 'assets/images/panasonic.png', 'name': 'Panasonic',
                              'details': """Description: Compact and versatile full-frame camera with advanced video features.
                                Resolution: 24.2MP\nSensor: Full-frame CMOS\nVideo: 6K @ 30fps, 4K @ 60fps\nISO Range: 100-51200 (expandable)\nLens Mount: L-mount
                                """
                              },
                               {'imagePath': 'assets/images/sony.png', 'name': 'Sony',
                               'details':""" Description: The hybrid powerhouse for both photography and videography.\nResolution: 33MP\nSensor: Full-frame Exmor R CMOS\nVideo: 4K UHD @ 60fps\nISO Range: 100-51200 (expandable)\nLens Mount: Sony E mount
                               """
                               },
                              {'imagePath': 'assets/images/tripod.png',
                                'name': 'Tripod',
                                'details': 'Description: Tripod helps to hold camera and shoots different angles \n Price : Rs.1000/-'
                              },
                              {'imagePath': 'assets/images/canon.png',
                                'name': 'Canon' ,
                                'details': """ Canon EOS R5
                                \nDescription: A professional-grade mirrorless camera with unparalleled image quality.\nResolution: 45MP\nSensor: Full-frame CMOS\nVideo: 8K UHD @ 30fps \nISO Range: 100-51200 (expandable)\nLens Mount: RF mount
                                """
                              },
                              {'imagePath': 'assets/images/panasonic.png', 'name': 'Panasonic',
                                'details': """Description: Compact and versatile full-frame camera with advanced video features.
                                Resolution: 24.2MP\nSensor: Full-frame CMOS\nVideo: 6K @ 30fps, 4K @ 60fps\nISO Range: 100-51200 (expandable)\nLens Mount: L-mount
                                """
                              },
                              {'imagePath': 'assets/images/sony.png', 'name': 'Sony',
                                'details':""" Description: The hybrid powerhouse for both photography and videography.\nResolution: 33MP\nSensor: Full-frame Exmor R CMOS\nVideo: 4K UHD @ 60fps\nISO Range: 100-51200 (expandable)\nLens Mount: Sony E mount
                               """
                              },
                              {'imagePath': 'assets/images/tripod.png',
                                'name': 'Tripod',
                                'details': 'Description: Tripod helps to hold camera and shoots different angles \n Price : Rs.1000/-'
                              },
                              //


                            ]
                            )
                        )
                        );
                      },
                        
                        child: buildCategories('assets/images/cameras.png', "Cameras")
                    ),

                    buildCategories('assets/images/audio.jpg', "Audio"),
                    buildCategories('assets/images/kitchen.jpg', "Kitechen"),
                    buildCategories('assets/images/watches.png', "Watches"),
                    buildCategories('assets/images/smartphones.png', "Smartphones"),


                  ],
                ),
              ),
              Container(
                height: 150,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/banner2.jpg'),
                    fit: BoxFit.cover
                  ) ,


                ),
              ),
              // SizedBox(height: 1,),

              // Featured Products
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Text("Featured-Products" , style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
              ),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView(
                  shrinkWrap: true, // Important to make it work inside a Column
                  physics: const NeverScrollableScrollPhysics(), // Disable grid scrolling
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, // Number of columns
                    crossAxisSpacing: 10, // Space between columns
                    mainAxisSpacing: 10, // Space between rows
                    childAspectRatio: 0.8, // Width to height ratio
                  ),
                  children: [
                    buildProductCard("assets/images/iphone.png", "Iphone 15"),
                    buildProductCard("assets/images/nothing.png", "Nothing"),
                    buildProductCard("assets/images/canon.png", "Canon"),
                    buildProductCard("assets/images/panasonic.png", "Panasonic"),
                    buildProductCard("assets/images/tripod.png", "Tripod"),
                    buildProductCard("assets/images/watches.png", "Apple Watch"),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
  Widget buildCategories(String path , String name ){
    return Container(
      margin: EdgeInsets.all(10),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(path),
            radius: 30,
          ),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold , fontSize: 14),
          )
        ],
      ),
    );
  }
  Widget buildProductCard(String imagePath, String productName) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              productName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}


