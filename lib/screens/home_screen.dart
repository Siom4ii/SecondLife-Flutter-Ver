import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products = [
    // Existing Products
    Product(
        name: 'Rice Cooker',
        price: 'FREE',
        type: 'For Donation',
        image:
        'https://images-na.ssl-images-amazon.com/images/I/71dJQccaOAL.jpg'),
    Product(
        name: 'Elementary Books',
        price: 'FREE',
        type: 'For Donation',
        image:
        'https://littlefreelibrary.myshopify.com/cdn/shop/products/CoverChapterBook-min.jpg?v=1680966582&width=1080'),
    Product(
        name: 'Gaming Mouse',
        price: 'Trade for: Keyboard or Headset',
        type: 'For Trade',
        image:
        'https://www.itech.ph/wp-content/uploads/2023/07/Razer-Cobra-Lightweight-RGB-Wired-Gaming-Mouse-Black2-jpg.webp'),
    Product(
        name: 'Secondhand Bike',
        price: '₱2800',
        type: 'For Sale',
        image:
        'https://shop.raptor.com.ph/cdn/shop/products/RapiditeBlack_Gray_8f13f669-9040-4dc5-873d-d01794a8ef23_1334x1000.jpg?v=1595093759'),

    Product(
        name: 'Office Chair',
        price: '₱1500',
        type: 'For Sale',
        image:
        'https://modliving.com.ph/wp-content/uploads/2018/01/558-office-chair.jpg'),
    Product(
        name: 'Bluetooth Speaker',
        price: 'Trade for: Powerbank',
        type: 'For Trade',
        image:
        'https://upload.wikimedia.org/wikipedia/commons/6/67/JBL_Flip_3_bluetooth_speaker_%28DSCF2653%29.jpg'),
    Product(
        name: 'Old Clothes',
        price: 'FREE',
        type: 'For Donation',
        image:
        'https://ksj.jena.de/system/files/styles/content_image_725/private/2023-12/Alttextil_bearbeitet.jpg?itok=mAsW-VLC'),
    Product(
        name: 'Study Lamp',
        price: '₱350',
        type: 'For Sale',
        image:
        'https://www.ikea.com/ph/en/images/products/roedflik-desk-lamp-light-beige__1327054_pe944348_s5.jpg'),
    Product(
        name: 'Used Laptop',
        price: '₱8900',
        type: 'For Sale',
        image:
        'https://preview.redd.it/old-laptop-v0-4cj6dli8q5id1.jpeg?auto=webp&s=b839283e028bd9107a205ae44f8d8a63b37fe78a'),
    Product(
        name: 'School Bag',
        price: 'FREE',
        type: 'For Donation',
        image:
        'https://img.lazcdn.com/g/p/324be2bb6a26c671ce301f58db46019d.jpg_720x720q80.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9EDF4),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Row with SECONDLIFE + Profile Icon ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'SECONDLIFE',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SecondLife',
                      color: Color(0xFF3C5C78),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.person,
                      size: 30,
                      color: Color(0xFF3C5C78),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ProfileScreen()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // --- Search Bar ---
              TextField(
                style: const TextStyle(fontFamily: 'Altone'),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search',
                  hintStyle: const TextStyle(fontFamily: 'Altone'),
                  filled: true,
                  fillColor: Colors.blue[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // --- Filter Buttons ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilterButton(label: 'ALL', selected: true),
                  const SizedBox(width: 10),
                  FilterButton(label: 'FOR SALE'),
                  const SizedBox(width: 10),
                  FilterButton(label: 'FOR TRADE'),
                ],
              ),
              const SizedBox(height: 15),

              // --- Product Grid ---
              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        );
                      },
                      child: ProductCard(product: product),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FilterButton extends StatelessWidget {
  final String label;
  final bool selected;
  const FilterButton({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: selected ? Colors.blue[200] : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Altone',
          fontWeight: FontWeight.bold,
          color: selected ? Colors.black : Colors.black87,
        ),
      ),
    );
  }
}
