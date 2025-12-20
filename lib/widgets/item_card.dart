import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';
import '../pages/item_page_details.dart';

class ItemCard extends StatelessWidget {
  final LostFoundItem item;


  final bool showActions;
  final bool isFoundSection;
  final VoidCallback? onPrimaryAction;
  final VoidCallback? onDelete;

  const ItemCard({
    super.key,
    required this.item,
    this.showActions = false,
    this.isFoundSection = false,
    this.onPrimaryAction,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ItemDetailsPage(item: item),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  item.imagePath ??
                      'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                item.author,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),

              const Divider(),

              Text('Title: ${item.title}'),
              Text('Location: ${item.location}'),
              Text('Date: ${item.date}'),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: Wrap(
                  runSpacing: 8,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(
                            label: Text(item.category),
                            backgroundColor: Colors.blue.shade50,
                          ),

                          if (!showActions)
                            const Text(
                              'View Details »',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                          if (showActions)
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isFoundSection
                                        ? Colors.green.shade600
                                        : Colors.blue.shade600,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: onPrimaryAction,
                                  icon: const Icon(Icons.check_circle, size: 18),
                                  label: Text(
                                    isFoundSection ? 'Returned' : 'Found',
                                    style: const TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),

                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red.shade400,
                                    side: BorderSide(color: Colors.red.shade200),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: const EdgeInsets.all(10),
                                  ),
                                  onPressed: onDelete,
                                  child: const Icon(Icons.delete_outline, size: 20),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
