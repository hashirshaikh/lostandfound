import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';
import '../data/dummy_items.dart';

class AddItemPage extends StatefulWidget {
  const AddItemPage({super.key});

  @override
  State<AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  final _formKey = GlobalKey<FormState>();

  String type = 'Lost';
  String title = '';
  String location = '';
  String date = '';
  String category = 'Electronics';
  String contact = '';
  String description = '';
  String? imagePath;

  final List<String> categories = [
    'Electronics',
    'Accessories',
    'ID & Documents',
    'Bags',
    'Books & Stationery',
    'Clothing',
    'Jewellery',
    'Keys',
    'Others',
  ];

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (type == 'Found' && imagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Image is required for Found items'),
        ),
      );
      return;
    }

    _formKey.currentState!.save();

    dummyItems.insert(
      0,
      LostFoundItem(
        title: title,
        location: location,
        date: date,
        author: 'You',
        category: category,
        isFound: type == 'Found',
        contact: contact,
        description: description.isEmpty ? null : description,
        imagePath: imagePath,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Item'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TYPE
                _label('Type'),
                DropdownButtonFormField<String>(
                  initialValue: type,
                  items: ['Lost', 'Found']
                      .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ))
                      .toList(),
                  onChanged: (v) => setState(() => type = v!),
                  decoration: _decoration(),
                ),

                _gap(),


                _textField('Title', (v) => title = v),

                _gap(),

                _textField('Location', (v) => location = v),

                _gap(),


                _textField('Date', (v) => date = v),

                _gap(),

                _label('Category'),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  items: categories
                      .map((c) => DropdownMenuItem(
                    value: c,
                    child: Text(c),
                  ))
                      .toList(),
                  onChanged: (v) => category = v!,
                  decoration: _decoration(),
                ),

                _gap(),

                /// CONTACT
                _textField('Contact Number', (v) => contact = v),

                _gap(),

                /// DESCRIPTION (OPTIONAL)
                _textField(
                  'Description (Optional)',
                      (v) => description = v,
                  required: false,
                  maxLines: 3,
                ),

                _gap(),

                /// IMAGE (LAST)
                _label('Reference Image'),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      imagePath =
                      'https://picsum.photos/400/200?${DateTime.now()}';
                    });
                  },
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: imagePath == null
                        ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.image_outlined,
                              size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Upload Image'),
                        ],
                      ),
                    )
                        : ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        imagePath!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// POST BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Post', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _textField(
      String label,
      Function(String) onSaved, {
        bool required = true,
        int maxLines = 1,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        TextFormField(
          maxLines: maxLines,
          validator: required
              ? (v) => v == null || v.isEmpty ? 'Required' : null
              : null,
          onSaved: (v) => onSaved(v ?? ''),
          decoration: _decoration(),
        ),
      ],
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
  );

  InputDecoration _decoration() {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }

  Widget _gap() => const SizedBox(height: 16);
}
