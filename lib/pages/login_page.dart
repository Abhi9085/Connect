import 'package:connect/services/auth/auth_service.dart';
import 'package:connect/components/my_button.dart';
import 'package:connect/components/my_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  //email controller
  final TextEditingController _emailController = TextEditingController();
  //password controller
  final TextEditingController _passwordController = TextEditingController();

  //tap to go to the register page
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  void signUserIn() async {
    print("📩 Trying to sign in with:");
    print(
      "Email: ${_emailController.text}, Password: ${_passwordController.text}",
    );

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      print("✅ Login successful");
    } on FirebaseAuthException catch (e) {
      print("❌ Login failed: ${e.code}");
      // Optional: Show error to user via dialog/snackbar
    }
  }

  void login(BuildContext context) async {
    // auth service
    final authService = AuthService();

    //try login
    try {
      await authService.signInWithEmailPassword(
        _emailController.text,
        _passwordController.text,
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Image.asset(
              'assets/images/share.png', // <-- your image name
              height: 80,
              width: 80,
            ),
            const SizedBox(height: 20),
            //welcome
            Text(
              "Welcome To Connect",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            //email textfield
            MyTextField(
              hintText: "Email",
              obscureText: false,
              controller: _emailController,
            ),

            const SizedBox(height: 20),

            //password textfield
            MyTextField(
              hintText: "Password",
              obscureText: true,
              controller: _passwordController,
            ),

            const SizedBox(height: 20),

            //login button
            MyButton(
              text: "Login",
              onTap: () => login(context), // ✅ This is correct
            ),

            const SizedBox(height: 20),
            //register toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Register now",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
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
