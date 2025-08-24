import 'package:flutter/material.dart';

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

final List<Product> products = List.generate(
  10,
  (index) => Product(
    name: "Product ${index + 1}",
    price: (index + 1) * 10.0,
    image: "assets/images/download (2).jpeg",
    desc: "This is the product desc..",
  ),
);

Widget buildProduct(Product product, Function(Product) onAddToCart) {
  return Container(
    width: 250,
    margin: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 2),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                product.image,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const Positioned(
              top: 8,
              right: 8,
              child: Icon(Icons.favorite_border, color: Colors.red),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 3),
              Text("\$${product.price.toStringAsFixed(2)}",
                  style:
                      const TextStyle(fontSize: 13, color: Colors.green)),
              const SizedBox(height: 3),
              Row(
                children: List.generate(5, (index) {
                  return const Icon(Icons.star,
                      color: Colors.amber, size: 14);
                }),
              ),
              const SizedBox(height: 6),
              ElevatedButton(
                onPressed: () => onAddToCart(product), // 👈 هنا بستدعي الكولباك
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(40, 40),
                  padding: EdgeInsets.zero,
                ),
                child: const Icon(Icons.add_shopping_cart, size: 20),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
