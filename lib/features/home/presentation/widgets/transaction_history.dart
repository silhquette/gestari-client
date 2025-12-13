import 'package:flutter/material.dart';

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: ListTile(
        tileColor: Colors.white,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE5E5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.arrow_upward_rounded,
            color: Colors.red,
          ),
        ),
        title: const Text(
          'Transaksi 1',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1,
            letterSpacing: 0
          ),
        ), 
        subtitle: const Text(
          '28 Mar 2025, 08.51',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF7D7D7D),
            height: 1
          ),
        ),
        trailing: const Text(
          'Rp 100.000',
          style: TextStyle(
            fontSize: 15,
            color: Colors.red
          ),
        ),
      ),
    );
  }
}
