import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/models/product.dart';

class FilterProduct extends StatefulWidget {
  final List<Product>? productTypes;
  final String? selectedCategory;
  final void Function(String) onCategorySelected;
  const FilterProduct({
    super.key,
    this.productTypes,
    this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  State<FilterProduct> createState() => _FilterProductState();
}

class _FilterProductState extends State<FilterProduct> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Color(0xfffcf8f5),
          ),
          child: Row(
            children: widget.productTypes!.map((filter) {
              final isSelected = widget.selectedCategory == filter.name;
              return GestureDetector(
                onTap: () {
                  widget.onCategorySelected(filter.name.toString());
                },
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? Color(0xffe86a12)
                            : Colors.transparent,
                      ),
                    ),
                    curve: Curves.easeOut,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              filter.imageUrl.toString(),
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 100),
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: isSelected ? 15 : 15,
                            ),
                            child: Text(filter.name.toString()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
