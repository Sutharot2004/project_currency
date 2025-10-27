// lib/screens/currency_item.dart (with intl for number formatting)

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:project_currency/models/currency.dart';

class CurrencyItem extends StatelessWidget {
  final Currency currency;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CurrencyItem({
    Key? key,
    required this.currency,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat("#,##0.00", "en_US");

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        leading: CircleAvatar(child: Text(currency.symbol)),
        title: Text(currency.name),
        subtitle: Text(
          'Code: ${currency.code} | Rate: ${formatter.format(currency.exchangeRate)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blueAccent),
              onPressed: onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
