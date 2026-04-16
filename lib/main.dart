import 'package:flutter/material.dart';
import 'package:newapp/models/product.dart';
import 'package:newapp/providers/cart_provider.dart';
import 'package:newapp/screens/root_screen.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(create: (context) => CartProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Product> productTypes = [
    Product(
      name: "Pizza",
      imageUrl:
          "https://i.pinimg.com/736x/73/4e/0f/734e0fa60eb2f98c3ed053b5a8fffd0d.jpg",
    ),
    Product(
      name: "Salad",
      imageUrl:
          "https://i.pinimg.com/1200x/0a/6e/cb/0a6ecb5ffb6e4a64ce097af1debcea8c.jpg",
    ),
    Product(
      name: "Drink",
      imageUrl:
          "https://static.vecteezy.com/system/resources/previews/001/903/923/large_2x/soft-drinks-in-the-glass-on-the-table-free-photo.jpg",
    ),
    Product(
      name: "Dessert",
      imageUrl:
          "https://www.allrecipes.com/thmb/y-S61IJkYyCUjTMGYqkaoJGwBrY=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-228515-simple-creme-brulee-dessert-dmfs-4x3-821623e7a86548eeb89370ac23d5f251.jpg",
    ),
    Product(
      name: "Sides",
      imageUrl:
          "https://i.pinimg.com/1200x/1f/45/a0/1f45a007432128eafdf8a1ad6dcee45d.jpg",
    ),
  ];
  final List<Product> products = [
    // --- PIZZA ---
    Product(
      name: "Margarita",
      description: "Классика с томатным соусом, моцареллой и свежим базиликом.",
      type: "Pizza",
      price: 450,
      imageUrl:
          "https://ooni.com/cdn/shop/articles/20220211142347-margherita-9920_ba86be55-674e-4f35-8094-2067ab41a671.jpg?v=1737104576&width=1080",
    ),
    Product(
      name: "Pepperoni",
      description: "Пикантные колбаски пепперони, много сыра и томатный соус.",
      type: "Pizza",
      price: 550,
      imageUrl:
          "https://www.hunts.com/sites/g/files/qyyrlu211/files/uploadedImages/img_6934_48664.jpg",
    ),
    Product(
      name: "BBQ Chicken",
      description: "Куриное филе, соус барбекю, красный лук и бекон.",
      type: "Pizza",
      price: 620,
      imageUrl:
          "https://sallysbakingaddiction.com/wp-content/uploads/2014/03/barbecue-bbq-chicken-pizza-3.jpg",
    ),

    // --- SALADS ---
    Product(
      name: "Caesar",
      description: "Свежие листья салата, сочная курица, гренки и пармезан.",
      type: "Salad",
      price: 350,
      imageUrl:
          "https://flavorfulife.com/wp-content/uploads/2024/08/Chicken-caesar-salad-in-bowl.jpg",
    ),
    Product(
      name: "Greek Salad",
      description: "Свежие овощи, сыр фета, оливки и оливковое масло.",
      type: "Salad",
      price: 320,
      imageUrl:
          "https://www.thehungrybites.com/wp-content/uploads/2017/07/Authentic-Greek-salad-horiatiki-2.jpg",
    ),

    // --- DRINKS ---
    Product(
      name: "Coca Cola",
      description: "Натуральный лимонад с лимоном и мятой.",
      type: "Drink",
      price: 150,
      imageUrl:
          "https://theoriginalmaidsofhonour.co.uk/cdn/shop/products/CokeCan.png?v=1594893838&width=1080",
    ),
    Product(
      name: "Fanta",
      description: "Нежный кофе с молочной пенкой.",
      type: "Drink",
      price: 180,
      imageUrl:
          "https://reddragon-spb.ru/wa-data/public/shop/products/07/78/7807/images/23719/23719.970.jpg",
    ),

    // --- DESSERT ---
    Product(
      name: "Cheesecake",
      description: "Классический нью-йоркский десерт с ягодным соусом.",
      type: "Dessert",
      price: 280,
      imageUrl:
          "https://www.seriouseats.com/thmb/VAuEFUAePPa4QXEP3dhBHA4RvJA=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/20250904-SEA-WhiteChocolateCheesecake-LorenaMasso-HERO-206c88529afb4abbb2ca8f114b1d0f2b.jpg",
    ),
    Product(
      name: "Chocolate Brownie",
      description: "Насыщенный шоколадный десерт с орехами.",
      type: "Dessert",
      price: 250,
      imageUrl:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIzmbySkOEQSrSvM9BKtzXFoMwyUtxoDA0tg&s",
    ),

    // --- SIDES ---
    Product(
      name: "French Fries",
      description: "Хрустящий картофель фри с фирменным соусом.",
      type: "Sides",
      price: 150,
      imageUrl:
          "https://thecozycook.com/wp-content/uploads/2020/02/Copycat-McDonalds-French-Fries-.jpg",
    ),
    Product(
      name: "Chicken Nuggets",
      description: "Обжаренное куриное филе в хрустящей панировке.",
      type: "Sides",
      price: 220,
      imageUrl:
          "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2013/9/12/1/FN_Picky-Eaters-Chicken-Nuggets_s4x3.jpg.rend.hgtvcom.616.462.suffix/1383770571120.webp",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          primary: Colors.orange,
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.grey,
        ),
      ),

      home: RootScreen(productTypes: productTypes, products: products),
    );
  }
}
