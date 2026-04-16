import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/header.dart';
import 'package:newapp/models/product.dart';
import 'package:newapp/screens/cart_screen.dart';
import 'package:newapp/screens/home_screen.dart';
import 'package:newapp/screens/profile_screen.dart';

class RootScreen extends StatefulWidget {
  final List<Product>? productTypes;
  final List<Product>? products;
  const RootScreen({super.key, this.productTypes, this.products});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int currentIndex = 0;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeScreen(productTypes: widget.productTypes, products: widget.products),
      ProfileScreen(),
      CartScreen(),
    ];
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.redAccent, Colors.orangeAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.local_pizza_sharp,
                      size: 40,
                      color: Colors.redAccent,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "We Make pizza for world",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "user@example.com",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              selected: currentIndex == 0,
              selectedColor: Colors.redAccent,
              leading: const Icon(Icons.home),
              title: Text(
                "Home",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                setState(() => currentIndex = 0);
                Navigator.pop(context);
              },
            ),

            ListTile(
              selected: currentIndex == 1,
              selectedColor: Colors.redAccent,
              leading: const Icon(Icons.person),
              title: Text(
                "Profile",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                setState(() => currentIndex = 1);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SafeArea(
            child: Header(
              scaffoldKey: _scaffoldKey,
              onCartTap: () {
                setState(() {
                  currentIndex = 2;
                });
              },
            ),
          ),
          Expanded(child: pages[currentIndex]),
        ],
      ),
    );
  }
}
