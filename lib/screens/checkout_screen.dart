import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {

  final String productName;
  final String productPrice;

  const CheckoutScreen({

    super.key,

    required this.productName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "Checkout",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(

              "Order Summary",

              style: TextStyle(

                fontSize: 28,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(

              child: ListTile(

                leading: const Icon(

                  Icons.shopping_bag,

                  color: Colors.pink,
                ),

                title: Text(productName),

                subtitle:
                Text(productPrice),
              ),
            ),

            const SizedBox(height: 20),

            const Text(

              "Delivery Address",

              style: TextStyle(

                fontSize: 20,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(

              decoration: InputDecoration(

                hintText:
                "Enter Address",

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(

              "Payment Method",

              style: TextStyle(

                fontSize: 20,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.credit_card,
                ),

                title: const Text(
                  "Cash on Delivery",
                ),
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

                  showDialog(

                    context: context,

                    builder: (_) {

                      return AlertDialog(

                        title: const Text(
                          "Success",
                        ),

                        content: const Text(
                          "Order Placed Successfully",
                        ),

                        actions: [

                          TextButton(

                            onPressed: () {

                              Navigator.pop(context);
                              Navigator.pop(context);
                            },

                            child: const Text(
                              "OK",
                            ),
                          )
                        ],
                      );
                    },
                  );
                },

                child: const Text(

                  "Place Order",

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