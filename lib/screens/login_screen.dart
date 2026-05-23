import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;

  Future<void> loginUser() async {

    try {

      setState(() {
        isLoading = true;
      });

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(

        email:
        emailController.text.trim(),

        password:
        passwordController.text.trim(),
      );

      setState(() {
        isLoading = false;
      });

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder: (_) =>
          const HomeScreen(),
        ),
      );

    }

    on FirebaseAuthException catch (e) {

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(e.message ?? ""),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: SingleChildScrollView(

          child: Padding(

            padding:
            const EdgeInsets.all(20),

            child: Column(

              children: [

                const Icon(

                  Icons.shopping_bag,

                  size: 100,

                  color: Colors.pink,
                ),

                const SizedBox(height: 20),

                const Text(

                  "Fashion Store",

                  style: TextStyle(

                    fontSize: 32,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                TextField(

                  controller:
                  emailController,

                  decoration:
                  InputDecoration(

                    labelText: "Email",

                    prefixIcon:
                    const Icon(Icons.email),

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(

                  controller:
                  passwordController,

                  obscureText: true,

                  decoration:
                  InputDecoration(

                    labelText:
                    "Password",

                    prefixIcon:
                    const Icon(Icons.lock),

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(

                  width: double.infinity,

                  height: 55,

                  child: ElevatedButton(

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.pink,

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                    ),

                    onPressed:
                    isLoading
                        ? null
                        : loginUser,

                    child:
                    isLoading
                        ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                        : const Text(

                      "Login",

                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                        const RegisterScreen(),
                      ),
                    );
                  },

                  child: const Text(

                    "Create New Account",

                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}