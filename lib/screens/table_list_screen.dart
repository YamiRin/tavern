import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/table_provider.dart';
import '../models/table.dart';

class TableListScreen extends StatelessWidget {
  const TableListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tableProvider = context.watch<TableProvider>();
    final tables = tableProvider.tables;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Meja'),
      ),
      body: tables.isEmpty
          ? const Center(
              child: Text('Belum ada meja'),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: tables.length,
              itemBuilder: (context, index) {
                final table = tables[index];
                return _TableCard(table: table);
              },
            ),
    );
  }
}

class _TableCard extends StatelessWidget {
  final TableModel table;

  const _TableCard({required this.table});

  @override
  Widget build(BuildContext context) {
    final color = table.isOccupied ? Colors.red : Colors.green;

    return InkWell(
      onTap: () {
        context.go(
          '/table/${table.id}',
          extra: table,
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Meja ${table.number}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                table.isOccupied ? 'Terisi' : 'Kosong',
                style: TextStyle(
                  fontSize: 16,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (table.isOccupied && table.customerName != null) ...[
                const SizedBox(height: 8),
                Text(
                  table.customerName!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}