import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/model/myUser.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
// import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';  // Add this import
import 'package:flutter/material.dart';

class loginscreen1 extends StatelessWidget {
  static String routName = 'loginscreen1';
  const loginscreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder:(context, snapshot) {
      if(!snapshot.hasData){
        return SignInScreen(
          providers: [
            EmailAuthProvider(),
            // GoogleProvider(clientId: "956931422104-16o3fr60qlj0dim8v0otrfsqol5305uf.apps.googleusercontent.com"),                         // Add this line
          ],
          headerBuilder: (context, constraints, shrinkOffset) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.asset(appAsstes.routeImg),
              ),
            );
          },
          subtitleBuilder: (context, action) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: action == AuthAction.signIn
                  ? const Text('Welcome to FlutterFire, please sign in!')
                  : const Text('Welcome to Flutterfire, please sign up!'),
            );
          },
          footerBuilder: (context, action) {                       // Add from here...
            return const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text(
                'By signing in, you agree to our terms and conditions.',
                style: TextStyle(color: Colors.grey),
              ),
            );
          },

        );
      }
      return HomeScreen();
      },
    );
  }
}
