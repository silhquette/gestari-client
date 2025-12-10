import 'package:flutter/material.dart';
import 'package:gestari_client/home/widgets/transaction-history.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
              children: [headerSection(), balanceSection(), historySection()],
            ),
          )),
    );
  }

  Widget headerSection() {
    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
        CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage('assets/images/default-profile.jpg'),
        ),
        SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Eni Muryani',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.2),
            ),
            Text(
              'Kamis Wage, 2 April 2024',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ]),
    );
  }

  Widget balanceSection() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: const Text(
          'Saldo Anda',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
          ),
        ),
        subtitle: const Text(
          'Rp 1.250.000',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            height: 1.1,
            color: Colors.white,
          ),
        ),
        trailing: IconButton(
            onPressed: () {},
            icon:
                const Icon(Icons.visibility_off_outlined, color: Colors.white)),
      ),
    );
  }

  Widget historySection() {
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
                  ),
                ),
                TextButton(
                    style: const ButtonStyle(
                        overlayColor:
                            WidgetStatePropertyAll(Colors.transparent),
                        padding: WidgetStatePropertyAll(EdgeInsets.zero)),
                    onPressed: () => print('ditekan'),
                    child: const Text(
                      'Lihat semua',
                      style: TextStyle(fontSize: 15),
                    ))
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) => const TransactionHistory(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
