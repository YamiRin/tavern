import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/sales.dart';
import '../providers/sales_provider.dart';

class SalesScreen extends StatelessWidget {
  const SalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Report'),
      ),
      body: StreamBuilder<List<Sales>>(
        stream: Provider.of<SalesProvider>(context).salesStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No sales data yet.'));
          }

          final sales = snapshot.data!;

          return ListView.builder(
            itemCount: sales.length,
            itemBuilder: (context, index) {
              final sale = sales[index];
              return ListTile(
                title: Text(sale.menuName),
                subtitle: Text('Quantity: ${sale.quantity}'),
                trailing: Text(
                  'Total: Rp ${sale.total.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
