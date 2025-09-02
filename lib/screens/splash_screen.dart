import 'package:accessory_shop_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              //Logo
              Padding(
                padding: const EdgeInsets.only(left: 80, top: 80, right: 80),
                child: Image.asset('assets/images/kulaklik_1.png'),
              ),

              //Store Name
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Shine & Co.",
                  style: GoogleFonts.notoSerif(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              //WELCOME LETTER
              Text(
                "Discover your sparkle with us.",
                style: GoogleFonts.notoSerif(),
              ),
            ],
          ),

          //Button/Home_Screen
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            ),
            child: Padding(
              padding: const EdgeInsets.all(80),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Get Started",
                        style: TextStyle(color: Colors.white),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
