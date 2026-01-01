import 'package:flutter/material.dart';
import 'package:gestari_client/core/utils/date_helper.dart';
import 'package:gestari_client/core/utils/weton_helper.dart';
import 'package:gestari_client/features/home/presentation/providers/account_provider.dart';
import 'package:gestari_client/features/home/presentation/screens/setting_screen.dart';
import 'package:gestari_client/features/home/presentation/widgets/balance_section.dart';
import 'package:gestari_client/features/home/presentation/widgets/history_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
                    const BalanceSection(),
                    const HistorySection(),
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
}
