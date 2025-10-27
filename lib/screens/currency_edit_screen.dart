import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/currency.dart';
import '../providers/currency_provider.dart';
import 'package:intl/intl.dart';

class CurrencyEditScreen extends StatefulWidget {
  final Currency? currency;
  const CurrencyEditScreen({super.key, this.currency});

  @override
  State<CurrencyEditScreen> createState() => _CurrencyEditScreenState();
}

class _CurrencyEditScreenState extends State<CurrencyEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late String code, name, symbol, country;
  late double exchangeRate;
  bool isCrypto = false;

  @override
  void initState() {
    super.initState();
    if (widget.currency != null) {
      final c = widget.currency!;
      code = c.code;
      name = c.name;
      symbol = c.symbol;
      country = c.country;
      exchangeRate = c.exchangeRate;
      isCrypto = c.isCrypto;
    } else {
      code = '';
      name = '';
      symbol = '';
      country = '';
      exchangeRate = 1.0;
      isCrypto = false;
    }
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final isoNow = DateFormat("yyyy-MM-ddTHH:mm:ss").format(DateTime.now());

    final c = Currency(
      id: widget.currency?.id,
      code: code,
      name: name,
      symbol: symbol,
      country: country,
      exchangeRate: exchangeRate,
      isCrypto: isCrypto,
      createdAt: isoNow,
    );

    final provider = Provider.of<CurrencyProvider>(context, listen: false);

    if (widget.currency == null) {
      await provider.addCurrency(c);
    } else {
      await provider.updateCurrency(c);
    }
    // ส่งค่า true กลับไปหน้า list เพื่อ refresh
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.currency == null ? 'Add Currency' : 'Edit Currency'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: code,
                decoration: const InputDecoration(labelText: 'รหัสสกุลเงิน'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                onSaved: (v) => code = v!.toUpperCase(),
              ),
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: 'ชื่อสกุลเงิน'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                onSaved: (v) => name = v!,
              ),
              TextFormField(
                initialValue: symbol,
                decoration: const InputDecoration(labelText: 'สัญลักษณ์'),
                onSaved: (v) => symbol = v ?? '',
              ),
              TextFormField(
                initialValue: country,
                decoration: const InputDecoration(labelText: 'ประเทศต้นกำเนิด'),
                onSaved: (v) => country = v ?? '',
              ),
              TextFormField(
                initialValue: exchangeRate.toString(),
                decoration: const InputDecoration(
                  labelText: 'อัตราการแลกเปลี่ยนเงินไทย',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) => (v == null || double.tryParse(v) == null)
                    ? 'Enter a number'
                    : null,
                onSaved: (v) => exchangeRate = double.parse(v!),
              ),
              SwitchListTile(
                title: const Text('Is Crypto'),
                value: isCrypto,
                onChanged: (val) => setState(() => isCrypto = val),
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
