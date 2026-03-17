import 'package:flutter/material.dart';

import '../main.dart';

class TextFormFieldWidget extends StatelessWidget {
  final String label;
  final IconData icon;

  const TextFormFieldWidget({
    super.key,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: label,
        hintStyle: TextStyle(fontSize: 16, color: kBlack),
        prefixIcon: Icon(icon, color: kBlack, size: 32),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(60.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(60.0),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 0),
      ),
      style: TextStyle(fontSize: 18, color: kBlack),
    );
  }
}
