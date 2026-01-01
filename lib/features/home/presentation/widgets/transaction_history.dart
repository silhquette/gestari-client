import 'package:flutter/material.dart';
import 'package:gestari_client/core/utils/date_helper.dart';
import 'package:gestari_client/core/utils/numeric_helper.dart';
import 'package:gestari_client/features/home/data/models/transaction.dart';

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key, required this.transaction});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: ListTile(
        tileColor: Colors.white,
        leading: Builder(
          builder: (context) {
            if (transaction.status == 'income') {
              return Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5FFEA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.arrow_downward_rounded,
                  color: Colors.green,
                ),
              );
            } else if (transaction.status == 'outcome') {
              return Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE5E5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.arrow_upward_rounded,
                  color: Colors.red,
                ),
              );
            }
            return Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7E5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.equalizer_rounded,
                color: Colors.orange,
              ),
            );
          }
        ),
        title: Text(
          transaction.message ?? (transaction.status == 'outcome' ? 'Tarik tunai' : '-'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1,
            letterSpacing: 0
          ),
        ), 
        subtitle: Text(
          DateHelper.formatSingkat(DateTime.parse(transaction.createdAt)),
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF7D7D7D),
            height: 1
          ),
        ),
        trailing: Text(
          NumericHelper.formatRupiah(transaction.total),
          style: TextStyle(
            fontSize: 15,
            color: transaction.status == 'income'
              ? Colors.green
              : transaction.status == 'outcome'
                ? Colors.red
                : Colors.orange,
          ),
        ),
      ),
    );
  }
}
