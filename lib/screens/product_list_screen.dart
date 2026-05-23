import 'package:flutter/material.dart';

import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "Products",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(15),

        child: GridView.count(

          crossAxisCount: 2,

          crossAxisSpacing: 10,

          mainAxisSpacing: 10,

          children: [

            productCard(
              context,
              "Shoes",
              "\$60",
            ),

            productCard(
              context,
              "Jacket",
              "\$90",
            ),

            productCard(
              context,
              "T-Shirt",
              "\$25",
            ),

            productCard(
              context,
              "Dress",
              "\$70",
            ),
          ],
        ),
      ),
    );
  }

  Widget productCard(
      BuildContext context,
      String name,
      String price,
      ) {

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(
            builder: (_) =>
                ProductDetailsScreen(
                  productName: name,
                  productPrice: price,
                ),
          ),
        );
      },

      child: Card(

        elevation: 5,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(15),
        ),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.shopping_bag,

              size: 70,

              color: Colors.pink,
            ),

            const SizedBox(height: 10),

            Text(

              name,

              style: const TextStyle(

                fontSize: 18,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(

              price,

              style: const TextStyle(

                color: Colors.pink,

                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}