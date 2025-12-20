import 'package:flutter/material.dart';
import '../data/dummy_items.dart';
import '../widgets/item_card.dart';

class YourFoundItemsPage extends StatelessWidget {
  const YourFoundItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final foundItems =
    dummyItems.where((item) => item.isFound).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Found Items'),
      ),
      body: foundItems.isEmpty
          ? const Center(child: Text('No found items'))
          : ListView(
        children: foundItems.map((item) {
          return ItemCard(
            item: item,
            showActions: true,
            isFoundSection: true,
            onPrimaryAction: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item marked as returned'),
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
