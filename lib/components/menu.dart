import 'package:flutter/material.dart';
import 'package:newapp/components/product_item.dart';
import 'package:newapp/models/product.dart';

class Menu extends StatefulWidget {
  final List<Product> filteredProducts;

  const Menu({super.key, required this.filteredProducts});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: widget.filteredProducts.length,
      itemBuilder: (context, index) {
        return ProductItem(product: widget.filteredProducts[index]);
      },
    );
  }
}
