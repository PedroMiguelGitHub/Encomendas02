import 'package:flutter/material.dart';

import '../main.dart';

class NavigationBarWidget extends StatelessWidget {
  final IconData icon;
  final IconData iconSelected;
  final String title;

  const NavigationBarWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.iconSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationDestination(
      selectedIcon: Icon(iconSelected, color: kWhite,),
      icon: Icon(icon, color: kGrey,),
      label: title,
    );
  }
}
