import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:gestari_client/features/auth/presentation/screens/login_screen.dart';
import 'package:gestari_client/shared/widgets/gradient-button.dart';

class LogoutDialog extends ConsumerWidget {
  const LogoutDialog({super.key});

  Future<void> handleLogout(BuildContext context, WidgetRef ref) async {
    Navigator.of(context).pop(); // Close dialog first
    
    await ref.read(authProvider.notifier).logout();
    
    // Reset state to prevent LoginScreen listener from triggering
    ref.read(authProvider.notifier).resetState();
    
    if (context.mounted) {
      // Navigate to LoginScreen and clear all previous routes
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      shape: ShapeBorder.lerp(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        1,
      ),
      backgroundColor: Colors.white,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Image.asset(
            'assets/images/logout_illustration.png',
            height: 120,
          ),
          const SizedBox(height: 4),
          const Text(
            'Keluar dari Akun?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Anda dapat masuk kembali dengan memasukkan username dan kata sandi Anda.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
              letterSpacing: 0,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: <Widget>[
        GradientButton(
          label: 'Ya, Keluar',
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          onPressed: () {
            handleLogout(context, ref);
          },
        ),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            child: const Text(
              'Batal',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        )
      ],
    );
  }
}
