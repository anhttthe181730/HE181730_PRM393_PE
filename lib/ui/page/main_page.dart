import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'home_page.dart';
import 'product_detail_page.dart';
import '../widget/bottom_nav_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildCurrentPage(),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (currentIndex) {
      case 0:
        return const HomePage();
      case 1:
        return const ProductDetailPage();
      case 2:
        return const CartPage();
      default:
        return const HomePage();
    }
  }
}
