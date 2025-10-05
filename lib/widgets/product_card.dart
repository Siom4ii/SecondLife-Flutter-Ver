import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(product.image,
                    fit: BoxFit.cover, width: double.infinity),
              )),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text(product.price,
                    style: TextStyle(
                        color: Colors.redAccent, fontWeight: FontWeight.bold)),
                Text(product.type,
                    style: TextStyle(fontSize: 12, color: Colors.grey[700])),
              ],
            ),
          )
        ],
      ),
    );
  }
}
