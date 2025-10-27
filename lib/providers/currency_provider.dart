import 'package:flutter/material.dart';
import '../models/currency.dart';
import '../db/db_helper.dart';

class CurrencyProvider with ChangeNotifier {
  List<Currency> _currencies = [];
  final DBHelper _db = DBHelper();

  List<Currency> get currencies => _currencies;

  Future<void> loadCurrencies() async {
    _currencies = await _db.getAllCurrencies();
    print('Loaded currencies: ${_currencies.length}');
    notifyListeners();
  }

  Future<void> addCurrency(Currency c) async {
    await _db.insertCurrency(c);
    await loadCurrencies();
  }

  Future<void> updateCurrency(Currency c) async {
    await _db.updateCurrency(c);
    await loadCurrencies();
  }

  Future<void> deleteCurrency(int id) async {
    await _db.deleteCurrency(id);
    await loadCurrencies();
  }
}
