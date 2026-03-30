import 'package:flutter/material.dart';
import 'Pages/loading_page.dart';
import 'Pages/login_page.dart';
import 'Pages/register_page.dart';
import 'Pages/tab_bar.dart';
import 'Pages/recipe_page.dart';
import 'Pages/edit_profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFDF9),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFD5D69)),
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoadingScreen(),
        '/login': (context) => const Login(),
        '/register': (context) => const Register(),
        '/customTabBar': (context) => const CustomBottomNavigationBar(),
        '/recipe': (context) => const RecipeScreen(),
        '/editProfile': (context) => const EditProfile(),
      },
    );
  }
}