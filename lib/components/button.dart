import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/models/product.dart';
import 'package:newapp/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class Button extends StatefulWidget {
  final Product product;

  const Button({super.key, required this.product});

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Row(
      children: [
        GestureDetector(
          onTap: () {
            cart.removeFromCart(widget.product);
          },
          child: Icon(Icons.remove, color: Colors.white),
        ),
        SizedBox(width: 10),
        Text(
          widget.product.quantity.toString(),
          style: GoogleFonts.poppins(color: Colors.white),
        ),
        SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            cart.addToCart(widget.product);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ],
    );
  }
}
