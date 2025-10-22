import 'package:flutter/material.dart';

void main() {
  runApp(ShoeStoreApp());
}

class ShoeStoreApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shoe Store Profile',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: ShoeProfileScreen(),
    );
  }
}

// Model sepatu dengan fitur yang banyak dan tidak biasa
class Shoe {
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final bool isLimitedEdition;
  final List<String> colors;
  final List<String> sizes;

  Shoe({
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.isLimitedEdition,
    required this.colors,
    required this.sizes,
  });
}

class ShoeProfileScreen extends StatelessWidget {
  final Shoe shoe = Shoe(
    name: 'Galaxy Runner X',
    brand: 'StarStep',
    price: 299.99,
    imageUrl:
        'https://images.unsplash.com/photo-1600185368410-5db3c1b18e61?auto=format&fit=crop&w=400&q=80',
    category: 'Running',
    rating: 4.8,
    isLimitedEdition: true,
    colors: ['Black', 'Silver', 'Neon Green'],
    sizes: ['38', '39', '40', '41', '42'],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shoe Profile'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian gambar utama
            Center(
              child: Image.network(
                shoe.imageUrl,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),

            // Nama sepatu dan harga
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  shoe.name,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${shoe.price}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),

            // Brand, kategori, dan rating
            Row(
              children: [
                Chip(
                  label: Text(shoe.brand),
                  backgroundColor: Colors.orange[100],
                ),
                SizedBox(width: 8),
                Chip(
                  label: Text(shoe.category),
                  backgroundColor: Colors.blue[100],
                ),
                SizedBox(width: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow[700]),
                    SizedBox(width: 4),
                    Text(shoe.rating.toString()),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),

            // Fitur limited edition
            if (shoe.isLimitedEdition)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Limited Edition',
                  style: TextStyle(color: Colors.red[900]),
                ),
              ),
            SizedBox(height: 16),

            // Pilihan warna
            Text('Available Colors', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Row(
              children: shoe.colors
                  .map(
                    (color) => Container(
                      margin: EdgeInsets.only(right: 8),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: color == 'Black'
                            ? Colors.black
                            : color == 'Silver'
                            ? Colors.grey
                            : Colors.greenAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 16),

            // Pilihan ukuran
            Text('Available Sizes', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: shoe.sizes
                  .map(
                    (size) => ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(size),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 24),

            // Tombol aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_border),
                  label: Text('Wishlist'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_cart),
                  label: Text('Buy Now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
