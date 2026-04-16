import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Adress extends StatefulWidget {
  const Adress({super.key});

  @override
  State<Adress> createState() => _AdressState();
}

class _AdressState extends State<Adress> {
  String currentAdress = "";

  void _selectAdress() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        String tempAdress = "";
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Куда привезти заказ ? "),
                TextField(
                  decoration: InputDecoration(hintText: "Введите адрес"),
                  onChanged: (value) => {tempAdress = value},
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentAdress = tempAdress.isEmpty
                          ? currentAdress
                          : tempAdress;
                    });
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.orange,
                  ),

                  child: Text(
                    "Сохранить",
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _selectAdress,
      child: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xfffff1e7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.location_on),
                SizedBox(width: 8),
                Text(
                  currentAdress.isNotEmpty
                      ? currentAdress
                      : "Выберите адрес доставки",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Color(0xffe86a12),
                  ),
                ),
                Spacer(),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
