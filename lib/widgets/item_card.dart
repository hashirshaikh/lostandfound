import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';

class ItemCard extends StatelessWidget {
  final LostFoundItem item;

  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            Text(item.author,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            const Divider(),
            Text('Title: ${item.title}'),
            Text('Location: ${item.location}'),
            Text('Date: ${item.date}'),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(label: Text(item.category)),
                TextButton(
                  onPressed: () {},
                  child: const Text('View Details »'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


