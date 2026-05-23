import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor:
        Colors.pink,

        title: const Text(
          "Fashion Store",
        ),

        actions: [

          IconButton(

            onPressed: () {},

            icon: const Icon(
              Icons.shopping_cart,
            ),
          ),
        ],
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Container(

              height: 180,

              width: double.infinity,

              decoration: BoxDecoration(

                color: Colors.pink,

                borderRadius:
                BorderRadius.circular(20),
              ),

              child: const Center(

                child: Text(

                  "WELCOME TO\nFASHION STORE",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 28,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            TextField(

              decoration: InputDecoration(

                hintText:
                "Search Products",

                prefixIcon:
                const Icon(Icons.search),

                filled: true,

                fillColor:
                Colors.grey.shade200,

                border: OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),

                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(

              child: GridView.count(

                crossAxisCount: 2,

                crossAxisSpacing: 10,

                mainAxisSpacing: 10,

                children: [

                  productCard(
                    "Shoes",
                    "\$60",
                  ),

                  productCard(
                    "Jacket",
                    "\$90",
                  ),

                  productCard(
                    "T-Shirt",
                    "\$25",
                  ),

                  productCard(
                    "Dress",
                    "\$70",
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget productCard(
      String name,
      String price,
      ) {

    return Card(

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

          const SizedBox(height: 10),

          ElevatedButton(

            style:
            ElevatedButton.styleFrom(

              backgroundColor:
              Colors.pink,
            ),

            onPressed: () {},

            child: const Text(

              "Buy",

              style: TextStyle(
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}