import 'package:flutter/material.dart';
import '../data/dummy_items.dart';
import '../widgets/item_card.dart';

class YourLostItemsPage extends StatelessWidget {
  const YourLostItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lostItems =
    dummyItems.where((item) => !item.isFound).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Lost Items'),
      ),
      body: lostItems.isEmpty
          ? const Center(child: Text('No lost items'))
          : ListView(
        children: lostItems.map((item) {
          return ItemCard(
            item: item,
            showActions: true,
            isFoundSection: false,
            onPrimaryAction: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item marked as found'),
                ),
              );
            },
            onDelete: () {
              dummyItems.remove(item);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item deleted'),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
