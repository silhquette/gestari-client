import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/utils/account_helper.dart';
import 'package:gestari_client/core/utils/numeric_helper.dart';
import 'package:gestari_client/features/home/presentation/providers/account_provider.dart';

class BalanceSection extends ConsumerWidget {
  const BalanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AccountState state = ref.watch(accountProvider);

    final accountNumber = AccountHelper.formatFullAccountNumber(state.isLoading ? 0 : state.account?.number ?? 0);
    final balanceText = NumericHelper.formatRupiah(state.isLoading ? 0 : state.account?.currentBalance ?? 0);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: Text(
          accountNumber,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
          ),
        ),
        subtitle: Text(
          balanceText,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            height: 1.1,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}