import 'package:accessory_shop_app/component/accessory_tile.dart';
import 'package:accessory_shop_app/model/accessory_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

class Products extends StatelessWidget {
  final String name;
  const Products({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        child: Column(
          children: [
            //Product-Show All
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: GoogleFonts.notoSerif(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Show all",
                    style: TextStyle(
                      color: HexColor("#023e8a"),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            //Ürünler
            Row(
              children: [
                Expanded(
                  child: Consumer<AccessoryModel>(
                    builder: (context, value, child) {
                      return SizedBox(
                        height: 300,
                        child: GridView.builder(
                          scrollDirection: Axis.horizontal,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 1,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1 / 1.1,
                              ),
                          itemCount: value.accessoryItem.length,
                          itemBuilder: (context, index) {
                            return AccessoryTile(
                              name: value.accessoryItem[index][0],
                              price: value.accessoryItem[index][1],
                              imagePath: value.accessoryItem[index][2],
                              onPressed: () {
                                Provider.of<AccessoryModel>(
                                  context,
                                  listen: false,
                                ).addCartItem(index);
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
