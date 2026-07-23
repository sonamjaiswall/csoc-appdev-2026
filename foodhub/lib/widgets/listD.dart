import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  final String img;
  final String name;
  final String cuisine;
  final String rating;
  final String time;
  final VoidCallback onTap;

  RestaurantCard({
    required this.img,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: const Color.fromARGB(255, 53, 53, 53),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Container(
              height: 185,
              width: double.infinity,
              color: const Color.fromARGB(255, 255, 235, 204),
              child: Image.asset('assets/${img}',
              fit:BoxFit.fill)
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    cuisine,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      SizedBox(width: 4),
                      Text(rating, style: TextStyle(color: Colors.white)),
                      SizedBox(width: 16),
                      Icon(Icons.access_time, color: Colors.white70, size: 14),
                      SizedBox(width: 4),
                      Text(
                        time,
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),],),
            ),
          ],
        ),
      ),
    );
  }
}