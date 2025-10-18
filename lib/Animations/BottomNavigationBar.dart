import 'package:flutter/material.dart';
import '../Categories/CategoryScreen.dart';
import '../Home/HomeScreen.dart';
import '../LoveScreen/LoveScreen.dart';
import '../UserScreen/User.dart';
import 'Colors.dart';

class BottomNavigationBarExample extends StatefulWidget {
  const BottomNavigationBarExample({Key? key}) : super(key: key);
  static const String id = 'bottom_navigation_bar_example';

  @override
  _BottomNavigationBarExampleState createState() =>
      _BottomNavigationBarExampleState();
}

class _BottomNavigationBarExampleState
    extends State<BottomNavigationBarExample> with TickerProviderStateMixin {
  int selected = 0;

  final List<Widget> _screens = [
    Homescreen(),
    CategoryScreen(),
    LoveScreen(),
    AddAddressScreen(),
  ];

  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      _screens.length,
          (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 200),
        lowerBound: 0.8,
        upperBound: 1.2,
      ),
    );

    _animations = _controllers
        .map((controller) =>
        Tween<double>(begin: 1, end: 1.2).animate(controller))
        .toList();

    _controllers[selected].value = 1.2;
  }

  void _onItemTapped(int index) {
    setState(() {
      _controllers[selected].reverse();
      selected = index;
      _controllers[selected].forward();
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selected,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            currentIndex: selected,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            onTap: _onItemTapped,
            items: List.generate(4, (index) {
              final icons = [
                'assets/photos/home.png',
                'assets/photos/category.png',
                'assets/photos/heart.png',
                'assets/photos/user.png',
              ];

              final labels = ['Home', 'Category', 'Love', 'User'];

              return BottomNavigationBarItem(
                icon: ScaleTransition(
                  scale: _animations[index],
                  child: ImageIcon(AssetImage(icons[index])),
                ),
                label: labels[index],
              );
            }),
          ),
        ),
      ),
    );
  }
}
