import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9EDF4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Close button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.close, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              // Product image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(product.image),
              ),
              const SizedBox(height: 20),

              // Product Name
              Text(
                product.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Altone',
                ),
              ),

              // Price or Trade info
              Text(
                product.price.toUpperCase(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                  fontFamily: 'Altone',
                ),
              ),
              const SizedBox(height: 20),

              // Description
              const Text(
                'DESCRIPTION',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Altone',
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Logitech G203 RGB mouse. Looking for trade for a keyboard or headset.',
                style: const TextStyle(fontFamily: 'Altone'),
              ),
              const SizedBox(height: 20),

              // Details
              const Text(
                'DETAILS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Altone',
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '${product.type}\nLocation: Digos City\n\nTrader: Kc Baba',
                style: const TextStyle(fontFamily: 'Altone', fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
