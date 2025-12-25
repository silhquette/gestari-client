import 'package:flutter/material.dart';
import 'package:gestari_client/core/utils/account_helper.dart';
import 'package:gestari_client/core/utils/date_helper.dart';
import 'package:gestari_client/core/utils/numeric_helper.dart';
import 'package:gestari_client/core/utils/weton_helper.dart';
import 'package:gestari_client/features/home/presentation/providers/account_provider.dart';
import 'package:gestari_client/features/home/presentation/screens/setting_screen.dart';
import 'package:gestari_client/features/home/presentation/widgets/transaction_history.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/presentation/widgets/transaction_history_skeleton.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  void showEditSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SettingScreen(context: context);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // Trigger load account data once
    Future.microtask(() => ref.read(accountProvider.notifier).getAccount());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(accountProvider);
    return Scaffold(
      body: Builder(
        builder: (context) {
          if (state.error != null) {
            return Center(
              child: Text(
                'Error: ${state.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  stops: [0.0, 0.5],
                  colors: [
                    Color(0xFF095EA7),
                    Color(0xFF2A9DF4),
                  ],
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    headerSection(state),
                    balanceSection(state),
                    historySection(state),
                  ],
                ),
              ));
        }
      ),
    );
  }

  Widget headerSection(AccountState state) {
    final name = state.account?.name ?? '—';
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
        const CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage('assets/images/default-profile.jpg'),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              state.isLoading ? 'Memuat...' : 'Halo, $name',
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.2),
            ),
            Text(
              '${WetonHelper.getWeton(DateTime.now())}, ${DateHelper.formatTanpaNamaHari(DateTime.now())}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white54,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(onPressed: () => showEditSheet(context), icon: const Icon(Icons.settings, color: Colors.white))
      ]),
    );
  }

  Widget balanceSection(AccountState state) {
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

  Widget historySection(AccountState state) {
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
