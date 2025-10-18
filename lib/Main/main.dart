import 'package:flutter/material.dart';
import '../Animations/Splash-Screen.dart';
import '../Animations/BottomNavigationBar.dart';
import '../Auth/SignIn.dart';
import '../Auth/SignUp.dart';
import '../Auth/forgetPasswordScreen.dart';
import '../Auth/newPasswordScreen.dart';
import '../Auth/verifyCodeScreen.dart';
import '../Cart/CartScreen.dart' show CartScreen;
import '../Categories/CategoryScreen.dart';
import '../Home/HomeScreen.dart';
import '../LoveScreen/LoveScreen.dart';
import '../UserScreen/User.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../WatchList/WatchList.dart' show Watchlist;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  print("Token at start: $token");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: SplashScreen.id,
      routes: {
        SplashScreen.id: (context) => SplashScreen(),
        BottomNavigationBarExample.id: (context) => BottomNavigationBarExample(),
        Homescreen.id: (context) => Homescreen(),
        CategoryScreen.id: (context) => CategoryScreen(),
        LoveScreen.routeName: (context) => LoveScreen(),
        AddAddressScreen.id: (context) => AddAddressScreen(),
        Signin.id: (context) => Signin(),
        Signup.id: (context) => Signup(),
    ForgetPasswordScreen.id: (context) => const ForgetPasswordScreen(),
        VerifyCodeScreen.id: (context) => const VerifyCodeScreen(),
        NewPasswordScreen.id: (context) => const NewPasswordScreen(),
        CartScreen.routeName: (context) => const CartScreen(),
        Watchlist.routeName:(context) =>Watchlist(productId: '',),
      },
    );
  }
}
