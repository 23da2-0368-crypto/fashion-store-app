import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "My Cart",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            cartItem(
              "Shoes",
              "\$60",
            ),

            cartItem(
              "Jacket",
              "\$90",
            ),

            cartItem(
              "Dress",
              "\$70",
            ),

            const Spacer(),

            Container(

              padding:
              const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.pink,

                borderRadius:
                BorderRadius.circular(20),
              ),

              child: const Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  Text(

                    "Total",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 22,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  Text(

                    "\$220",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 22,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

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

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content:
                      Text("Checkout Successful"),
                    ),
                  );
                },

                child: const Text(

                  "Checkout",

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

  Widget cartItem(
      String name,
      String price,
      ) {

    return Card(

      margin:
      const EdgeInsets.only(bottom: 15),

      child: ListTile(

        leading: const Icon(
          Icons.shopping_bag,
          color: Colors.pink,
        ),

        title: Text(name),

        subtitle: Text(price),

        trailing: const Icon(
          Icons.delete,
          color: Colors.red,
        ),
      ),
    );
  }
}