import 'package:accessory_shop_app/component/cart_item_tile.dart';
import 'package:accessory_shop_app/model/accessory_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AccessoryModel>(
        builder: (context, value, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //back button
              Padding(
                padding: const EdgeInsets.all(24),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Row(
                    children: [
                      Container(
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

                      Padding(
                        padding: const EdgeInsets.only(left: 140),
                        child: Text(
                          "Order Details",
                          style: GoogleFonts.notoSerif(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  "My Cart",
                  style: GoogleFonts.notoSerif(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: ListView.builder(
                  itemCount: value.cartList.length,
                  padding: EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    return CartItemTile(
                      name: value.cartList[index][0],
                      price: value.cartList[index][1],
                      imagePath: value.cartList[index][2],
                      onPressed: () {
                        Provider.of<AccessoryModel>(
                          context,
                          listen: false,
                        ).removeCartItem(index);
                      },
                    );
                  },
                ),
              ),

              //totsl & pay now
              Padding(
                padding: EdgeInsets.all(36),
                child: Container(
                  height: 65,
                  decoration: BoxDecoration(
                    color: HexColor("#1D53F4"),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "CHECKOUT (\$" + value.calculateTotal() + ")",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
