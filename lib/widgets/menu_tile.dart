import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class MenuTile extends StatelessWidget {
  final MenuItem menu;
  final bool available;
  final VoidCallback? onTap;

  const MenuTile({
    super.key,
    required this.menu,
    required this.available,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        menu.name,
        style: TextStyle(
          color: available ? null : Colors.grey,
        ),
      ),
      subtitle: Text("Rp ${menu.price}"),
      trailing: available
          ? null
          : const Text(
              "Sold Out",
              style: TextStyle(color: Colors.red),
            ),
      onTap: available ? onTap : null,
    );
  }
}
