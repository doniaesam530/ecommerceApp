import 'package:ecommerce_app/drawer.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = "";

  @override
  void initState() {
    super.initState();
    loadUser();
  }
  
  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString("username") ?? "";
    });
  }
  @override
  Widget build(BuildContext context) {
    final images = [
      "assets/images/2-portfolio.jpg",
      "assets/images/663b67c69a3433ab38bbe3a5_cover-img-product-photography.webp",
      "assets/images/download.jpeg",
    ];
    final List<Product> products = List.generate(
    10,
    (index) => Product(
      name: "Product ${index + 1}",
      price: (index + 1) * 10.0,
      image: "assets/images/download (2).jpeg",
      desc: "This is the product desc..",
    ),
  );

    final PageController controller = PageController(viewportFraction: 0.8);

    return Scaffold(
      appBar: AppBar(
        title:Text("E-commerce App"),
      ),

      // Drawer
      drawer: DrawerApp(),

      // Body
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            const Center(
              child: Text(
                "Welcome to our Shop",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 250,
              child: GridView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 12,
              childAspectRatio: 0.5,
              ),
            itemBuilder: (context, index) {
            return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
            images[index],
            fit: BoxFit.cover,
             ),
            );
           },
          ),
        ),

            const SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(8),
           child: Text(
           "Products",
          style: TextStyle(fontSize:24, fontWeight: FontWeight.bold),
         ),
         ),

            // 🔹 Products Section
            Container(
              height: 250,
              child: GridView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              ),
            itemBuilder: (context, index) {
            return buildProduct(products[index]);
            },
           ),
         ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
 Widget buildProduct(Product product) {
  return Container(
    width: 160,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 2),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.asset(
            product.image,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 3),
        Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 3),
              Text(
                "\$${product.price.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 13, color: Colors.green),
              ),
              SizedBox(height: 3),
              Text(
                product.desc,
                style: TextStyle(fontSize: 8, color: Colors.black38),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

class Product {
  final String name;
  final double price;
  final String image;
  final String desc;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.desc,
  });
}
