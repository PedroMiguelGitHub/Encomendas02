import 'package:flutter/material.dart';

import '../main.dart';

class GridContainer extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color colors;

  const GridContainer({super.key, required this.text, required this.icon, required this.colors,});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: (){},
        borderRadius: BorderRadius.circular(24.0),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: colors,size: 56),
              Text(text,style: TextStyle(fontSize: 16, color: kBlack),),
            ],
          ),
        ),
      ),
    );
  }
}
