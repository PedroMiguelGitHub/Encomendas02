import 'package:encomendas02/main.dart';
import 'package:encomendas02/pages/cart_page.dart';
import 'package:encomendas02/pages/favorites_page.dart';
import 'package:encomendas02/pages/home_page.dart';
import 'package:encomendas02/pages/orders_page.dart';
import 'package:flutter/material.dart';

import 'models/navigation_bar_widget.dart';

class FoodHomePage extends StatefulWidget {
  const FoodHomePage({super.key});

  @override
  State<FoodHomePage> createState() => _FoodHomePageState();
}

class _FoodHomePageState extends State<FoodHomePage> {
  int currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    CartPage(),
    OrdersPage(),
    FavoritesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: _pages),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        child: NavigationBar(
          animationDuration: Duration(milliseconds: 500),
          labelPadding: EdgeInsets.all(4.0),
          elevation: 6.0,
          indicatorColor: kGreen,
          destinations: [
            NavigationBarWidget(
              icon: Icons.home_outlined,
              title: 'Home',
              iconSelected: Icons.home,
            ),
            NavigationBarWidget(
              icon: Icons.shopping_cart_outlined,
              title: 'Cart',
              iconSelected: Icons.shopping_cart,
            ),
            NavigationBarWidget(
              icon: Icons.bookmark_border_sharp,
              title: 'Orders',
              iconSelected: Icons.bookmark,
            ),
            NavigationBarWidget(
              icon: Icons.favorite_outline,
              title: 'Favorites',
              iconSelected: Icons.favorite,
            ),
          ],
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}