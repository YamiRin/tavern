import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/menu_item.dart';
import '../providers/menu_provider.dart';
import '../providers/stock_provider.dart';

class AddMenuScreen extends StatefulWidget {
  const AddMenuScreen({super.key});

  @override
  State<AddMenuScreen> createState() => _AddMenuScreenState();
}

class _AddMenuScreenState extends State<AddMenuScreen> {
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  final Map<String, int> _ingredients = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<StockProvider>().fetchIngredients(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ingredients =
        context.watch<StockProvider>().ingredients;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Menu')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Menu Name'),
          ),
          TextField(
            controller: _priceCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Price'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ingredients',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...ingredients.map((ing) {
            return Row(
              children: [
                Expanded(child: Text(ing.name)),
                SizedBox(
                  width: 60,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    onChanged: (v) {
                      final qty = int.tryParse(v) ?? 0;
                      if (qty > 0) {
                        _ingredients[ing.id] = qty;
                      } else {
                        _ingredients.remove(ing.id);
                      }
                    },
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _saveMenu,
            child: const Text('Save Menu'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveMenu() async {
    final menu = MenuItem(
      id: FirebaseFirestore.instance.collection('menus').doc().id,
      name: _nameCtrl.text,
      price: double.parse(_priceCtrl.text),
      category: 'default',
      ingredients: _ingredients,
    );

    await context.read<MenuProvider>().addMenuItem(menu);

    if (!mounted) return;
    Navigator.pop(context);
  }
}