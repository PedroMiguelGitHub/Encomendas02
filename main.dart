import 'package:encomendas02/food_home_page.dart';
import 'package:encomendas02/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color kBlack = Color(0xFF363636);
const Color kGrey = Color(0xFF9E9E9E);
const Color kGreyBorder = Color(0xFFCBCBCB);
const Color kWhite = Color(0xFFF6F6F6);
const Color kGreen = Color(0xFF43B362);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          surface: kWhite,
          primary: kBlack
        ),
        appBarTheme: AppBarTheme(
          iconTheme: IconThemeData(color: kBlack)
        ),
        hintColor: kBlack,
      ),
      title: 'Flutter Demo',
      home: FoodHomePage(),
    );
  }
}
