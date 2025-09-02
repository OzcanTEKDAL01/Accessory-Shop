import 'package:accessory_shop_app/component/products.dart';
import 'package:accessory_shop_app/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //back button - search button
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.grey[700],
                        size: 16,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartScreen()),
                    ),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // WELCOME TO SHİNE & CO.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 130),
              child: Text(
                "WELCOME TO SHİNE & CO.",
                style: GoogleFonts.notoSerif(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Divider(),
            ),

            const SizedBox(height: 16),

            //LETTER
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Audio shop on Rustaveli Ave 57.",
                    style: GoogleFonts.notoSerif(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "This shop offers both product and services",
                    style: GoogleFonts.notoSerif(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            //Prodeucts
            Products(name: "Products"),

            const SizedBox(height: 24),

            //Prodeucts
            Products(name: "Accessories"),
          ],
        ),
      ),
    );
  }
}
