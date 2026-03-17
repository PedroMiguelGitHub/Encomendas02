import 'package:flutter/material.dart';

import '../main.dart';
import 'grid_container.dart';

class GridModelContainer extends StatelessWidget {
  const GridModelContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        GridContainer(
          text: 'Transport',
          icon: Icons.car_crash,
          colors: kGreen,
        ),
        GridContainer(
          text: 'Food',
          icon: Icons.fastfood,
          colors: Colors.deepOrangeAccent,
        ),
        GridContainer(
          text: 'Dine Out',
          icon: Icons.dinner_dining,
          colors: kGreen,
        ),
        GridContainer(
          text: 'Mart',
          icon: Icons.wallet_travel,
          colors: kGreen,
        ),
        GridContainer(
          text: 'Shopping',
          icon: Icons.shopping_bag,
          colors: Colors.deepOrangeAccent,
        ),
        GridContainer(
          text: 'All',
          icon: Icons.all_inbox,
          colors: kGreen,
        ),
      ],
    );
  }
}
