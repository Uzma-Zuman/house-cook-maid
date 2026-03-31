import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:house_cook_maid/screens/forget%20password.dart';
import 'package:house_cook_maid/screens/housecookmaid_screen.dart';
import 'package:house_cook_maid/screens/profile_screen.dart';
import 'package:house_cook_maid/screens/sign_up_screen.dart';
import 'package:house_cook_maid/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HouseCookMaidScreen(),
        '/profile': (context) => ProfileScreen(),
        '/signUp': (context) => SignUpScreen(),
        '/forgotPassword': (context) => ForgotPasswordScreen(),
      },
    );
  }
}
