// lib/screens/currency_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/currency_provider.dart';
import '../models/currency.dart';
import 'currency_edit_screen.dart';

class CurrencyListScreen extends StatefulWidget {
  @override
  _CurrencyListScreenState createState() => _CurrencyListScreenState();
}

class _CurrencyListScreenState extends State<CurrencyListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<CurrencyProvider>(context, listen: false).loadCurrencies();
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<CurrencyProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Currencies')),
      body: prov.currencies.isEmpty
          ? const Center(child: Text('ยังไม่มีข้อมูลสกุลเงิน'))
          : ListView.builder(
              itemCount: prov.currencies.length,
              itemBuilder: (ctx, i) {
                final c = prov.currencies[i];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: ListTile(
                    title: Text('${c.code} - ${c.name}'),
                    subtitle: Text(
                      '${c.symbol} • ${c.country}\nอัตราแลกเปลี่ยน: ${c.exchangeRate}',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.currency_exchange,
                            color: Colors.blue,
                          ),
                          tooltip: 'แปลงค่าเงินบาท',
                          onPressed: () => _showConvertDialog(context, c),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => CurrencyEditScreen(currency: c),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await prov.deleteCurrency(c.id!);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const CurrencyEditScreen())),
      ),
    );
  }

  // ฟังก์ชันแปลงค่าเงินบาท

  void _showConvertDialog(BuildContext context, Currency c) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('แปลงค่าเงินบาท → ${c.code}'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'จำนวนเงินบาท (THB)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            child: const Text('ยกเลิก'),
            onPressed: () => Navigator.pop(ctx),
          ),
          ElevatedButton(
            child: const Text('คำนวณ'),
            onPressed: () {
              final text = controller.text;
              if (text.isEmpty) return;
              final amountTHB = double.tryParse(text);
              if (amountTHB == null) return;

              final converted = amountTHB / c.exchangeRate;

              Navigator.pop(ctx); // ปิด dialog ป้อนข้อมูล

              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('ผลลัพธ์'),
                  content: Text(
                    '฿${amountTHB.toStringAsFixed(2)} = '
                    '${converted.toStringAsFixed(2)} ${c.code}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('ตกลง'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
