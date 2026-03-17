import 'package:encomendas02/main.dart';
import 'package:encomendas02/models/grid_container.dart';
import 'package:encomendas02/models/grid_model_container.dart';
import 'package:encomendas02/models/info_card.dart';
import 'package:flutter/material.dart';
import 'package:encomendas02/models/text_field.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leadingWidth: 60,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.person),
          iconSize: 32.0,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            padding: EdgeInsets.all(6.0),
            shape: CircleBorder(),
          ),
        ),
        title: TextFormFieldWidget(label: 'Search', icon: Icons.search),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications),
              iconSize: 26.0,
              style: IconButton.styleFrom(backgroundColor: Colors.white),
            ),
          ),
        ],
      ),
      body: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GridModelContainer(),
                SizedBox(height: 24),
                Row(
                  spacing: 12.0,
                  children: [
                    InfoCard(
                      title: 'Payment',
                      subTitle: 'Add a Card',
                      icon: Icons.money,
                    ),
                    InfoCard(
                      title: 'Grab Reward',
                      subTitle: '0',
                      icon: Icons.present_to_all,
                    ),
                  ],
                ),
                SizedBox(height: 26),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Food For You',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text('See All', style: TextStyle(color: kGrey)),
                    ),
                  ],
                ),
                SizedBox(height: 26),
                SizedBox(
                  height: 250,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      FoodCard(
                        title: "Bolo de chocolate",
                        imageUrl:
                        "https://media.istockphoto.com/id/1313708591/pt/foto/"
                            "carrot-cake-with-chocolate-icing-brazilian-cake.jpg?"
                            "s=612x612&w=0&k=20&c=KAgiwQjgugv0SR-w6oiNH3On1KVDEunxSN4dhw_5cvc=",
                        price: 7.50,
                        oldPrice: 8.50,
                        rating: 4.5,
                        time: "80 mins",
                      ),FoodCard(
                        title: "Bolo de chocolate",
                        imageUrl:
                        "https://media.istockphoto.com/id/1313708591/pt/foto/"
                            "carrot-cake-with-chocolate-icing-brazilian-cake.jpg?"
                            "s=612x612&w=0&k=20&c=KAgiwQjgugv0SR-w6oiNH3On1KVDEunxSN4dhw_5cvc=",
                        price: 7.50,
                        oldPrice: 8.50,
                        rating: 4.5,
                        time: "80 mins",
                      ),FoodCard(
                        title: "Bolo de chocolate",
                        imageUrl:
                        "https://media.istockphoto.com/id/1313708591/pt/foto/"
                            "carrot-cake-with-chocolate-icing-brazilian-cake.jpg?"
                            "s=612x612&w=0&k=20&c=KAgiwQjgugv0SR-w6oiNH3On1KVDEunxSN4dhw_5cvc=",
                        price: 7.50,
                        oldPrice: 8.50,
                        rating: 4.5,
                        time: "80 mins",
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final double price;
  final double oldPrice;
  final double rating;
  final String time;

  const FoodCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
      ),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 8),

            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: kBlack,
              ),
            ),

            SizedBox(height: 4),

            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                SizedBox(width: 4),
                Text('$rating'),
                Text(
                  ' (212+ review)',
                  style: TextStyle(color: kGrey, fontSize: 12),
                ),
              ],
            ),

            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'R\$${price.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: kBlack,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'R\$${oldPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: kGrey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),

                Text(time, style: TextStyle(color: kGrey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
