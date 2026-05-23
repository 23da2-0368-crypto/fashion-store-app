import 'package:flutter/material.dart';

import 'checkout_screen.dart';

class ProductDetailsScreen extends StatelessWidget {

  final String productName;
  final String productPrice;

  const ProductDetailsScreen({

    super.key,

    required this.productName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: Text(productName),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Container(

              height: 250,

              width: double.infinity,

              decoration: BoxDecoration(

                color: Colors.pink.shade100,

                borderRadius:
                BorderRadius.circular(20),
              ),

              child: const Icon(

                Icons.shopping_bag,

                size: 120,

                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 30),

            Text(

              productName,

              style: const TextStyle(

                fontSize: 28,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(

              productPrice,

              style: const TextStyle(

                fontSize: 24,

                color: Colors.pink,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(

              "This is a premium fashion product with high quality materials and modern design.",

              style: TextStyle(
                fontSize: 16,
              ),
            ),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.pink,
                ),

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                      CheckoutScreen(
                        productName:
                        productName,

                        productPrice:
                        productPrice,
                      ),
                    ),
                  );
                },

                child: const Text(

                  "Buy Now",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 18,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}