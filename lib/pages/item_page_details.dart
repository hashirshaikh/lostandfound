import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';

class ItemDetailsPage extends StatelessWidget {
  final LostFoundItem item;

  const ItemDetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: 'Lost ', style: TextStyle(color: Colors.blue)),
              TextSpan(text: 'and ', style: TextStyle(color: Colors.black)),
              TextSpan(text: 'Found', style: TextStyle(color: Colors.orange)),
            ],
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(
                    item.imagePath ??
                        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),


            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item.author,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      Text(
                        item.date,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 30),

                  _infoRow('Title', item.title),
                  _infoRow('Location', item.location),
                  _infoRow('Date', item.date),
                  _infoRow('Category', item.category),

                  _infoRow(
                    'Type',
                    item.isFound ? 'Found' : 'Lost',
                    valueColor:
                    item.isFound ? Colors.green : Colors.red,
                  ),

                  _infoRow('Contact', item.contact),

                  if (item.description != null)
                    _infoRow('Description', item.description!),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
      String label,
      String value, {
        Color valueColor = Colors.black,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(color: valueColor),
            ),
          ],
        ),
      ),
    );
  }
}
