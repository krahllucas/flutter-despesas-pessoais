import 'dart:math';

import 'package:expenses/models/transaction.dart';
import 'transaction_form.dart';
import 'transaction_list.dart';
import 'package:flutter/material.dart';

class TransactionUser extends StatefulWidget {
  @override
  _TransactionUserState createState() => _TransactionUserState();
}

class _TransactionUserState extends State<TransactionUser> {
  final _transactions = [
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't1',
      title: 'Novo tenis de corrida',
      value: 300.75,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: 'Conta de internet',
      value: 110.99,
      date: DateTime.now(),
    ),
  ];

  _addTransaction(String title, double value) {
    final newTransaction = Transaction(
      id: Random().nextDouble().toString(),
      title: title,
      value: value,
      date: DateTime.now(),
    );

    setState(() {
      _transactions.add(newTransaction);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TransactionList(_transactions),
        TransactionForm(_addTransaction),
      ],
    );
  }
}
