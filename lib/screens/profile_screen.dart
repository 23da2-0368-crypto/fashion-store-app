import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final user =
    FirebaseAuth.instance.currentUser;

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "Profile",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const CircleAvatar(

              radius: 60,

              backgroundColor:
              Colors.pink,

              child: Icon(

                Icons.person,

                size: 70,

                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            const Text(

              "Fashion Store User",

              style: TextStyle(

                fontSize: 28,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(

              user?.email ?? "",

              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 40),

            profileTile(
              Icons.shopping_bag,
              "My Orders",
            ),

            profileTile(
              Icons.favorite,
              "Wishlist",
            ),

            profileTile(
              Icons.settings,
              "Settings",
            ),

            profileTile(
              Icons.help,
              "Help Center",
            ),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.red,
                ),

                onPressed: () async {

                  await FirebaseAuth.instance
                      .signOut();

                  Navigator.pop(context);
                },

                child: const Text(

                  "Logout",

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

  Widget profileTile(
      IconData icon,
      String title,
      ) {

    return Card(

      margin:
      const EdgeInsets.only(bottom: 15),

      child: ListTile(

        leading: Icon(
          icon,
          color: Colors.pink,
        ),

        title: Text(title),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}