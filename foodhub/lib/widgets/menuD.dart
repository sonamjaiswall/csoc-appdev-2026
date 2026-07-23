import 'package:flutter/material.dart';

class MenuItemCard extends StatelessWidget {
  final String name;
  final String description;
  final String price;
  final VoidCallback? onAdd;

  MenuItemCard({
    required this.name,
    required this.description,
    required this.price,
    this.onAdd
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 53, 53, 53),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [

            Container(
              width: 75,
              height: 75,
              color: Colors.orange.shade100,
              child: Icon(Icons.fastfood, color: const Color.fromARGB(255, 231, 138, 0), size: 30),
            ),
            SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6),
                  Text(
                    '\$$price',
                    style: TextStyle(
                      color: Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8),
            OutlinedButton(
              onPressed: onAdd,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 186, 95),
                side: BorderSide(color: Colors.orangeAccent),
              ),
              child: Text('+ Add'),
            ),
          ],
        ),
      ),
    );
  }
}