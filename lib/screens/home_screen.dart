import 'package:flutter/material.dart';
import 'package:newapp/components/adress.dart';
import 'package:newapp/components/filter_product.dart';
import 'package:newapp/components/menu.dart';
import 'package:newapp/models/product.dart';

class HomeScreen extends StatefulWidget {
  final List<Product>? productTypes;
  final List<Product>? products;

  const HomeScreen({super.key, this.productTypes, this.products});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedCategory;

  List<Product> get filteredProducts {
    List<Product> result = widget.products ?? [];

    if (selectedCategory != null && selectedCategory!.isNotEmpty) {
      result = result.where((product) {
        return product.type == selectedCategory;
      }).toList();
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Adress(),
          FilterProduct(
            productTypes: widget.productTypes ?? [],
            selectedCategory: selectedCategory,
            onCategorySelected: (name) {
              setState(() {
                if (selectedCategory == name) {
                  selectedCategory = null;
                } else {
                  selectedCategory = name;
                }
              });
            },
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(-1, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: Menu(
                key: ValueKey(selectedCategory),
                filteredProducts: filteredProducts,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
