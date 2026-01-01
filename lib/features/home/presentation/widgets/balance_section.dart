import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/presentation/providers/account_provider.dart';
import 'package:gestari_client/features/home/presentation/widgets/transaction_history.dart';
import 'package:gestari_client/features/home/presentation/widgets/transaction_history_skeleton.dart';

class BalanceSection extends ConsumerWidget {
  const BalanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AccountState state = ref.watch(accountProvider);

    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Transaksi',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0
                  ),
                ),
                TextButton(
                    style: const ButtonStyle(
                        overlayColor:
                            WidgetStatePropertyAll(Colors.transparent),
                        padding: WidgetStatePropertyAll(EdgeInsets.zero)),
                    onPressed: () {},
                    child: const Text(
                      'Lihat semua',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey
                      ),
                    ))
              ],
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await ref.read(accountProvider.notifier).getAccount();
                },
                child: Builder(
                  builder: (context) {
                    if (state.isLoading) {
                      return const TransactionHistorySkeleton();
                    } else if (state.account == null) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          Center(
                            child: Padding(
                              padding: EdgeInsets.only(top: 24),
                              child: Text('Belum ada transaksi.'),
                            ),
                          ),
                        ],
                      );
                    } else if (state.account!.transactions.isEmpty) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          Center(
                            child: Padding(
                              padding: EdgeInsets.only(top: 24),
                              child: Text('Belum ada transaksi.'),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return ListView.builder(
                        reverse: true,
                        shrinkWrap: true,
                        itemCount: state.account!.transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = state.account!.transactions[index];
                          return TransactionHistory(transaction: transaction);
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}