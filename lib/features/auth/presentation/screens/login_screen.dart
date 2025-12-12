import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:gestari_client/features/auth/presentation/widgets/curved-bottom-clipper.dart';
import 'package:gestari_client/features/auth/presentation/widgets/login_form.dart';
import 'package:gestari_client/features/home/presentation/screens/home_screen.dart';

class LoginScreen extends ConsumerWidget {
  LoginScreen({super.key});

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    ref.listen<AuthState>(authProvider, (AuthState? previous, AuthState next) {
      // Ignore the initial call and only react when a login attempt finishes
      if (previous == null) return;

      // React when loading -> not loading transition occurs (i.e. request finished)
      if (previous.isLoading && !next.isLoading) {
        if (next.isSuccess == true) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
        } else if (next.isSuccess == false && next.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(next.error!)),
          );
        }
      }
    });

    return Scaffold(
      // Dismiss keyboard when tapping outside input fields
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              background(),
              SafeArea(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8, top: 32),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Masuk Akun',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        'Mari masukkan data diri Anda sebagai pemilik rekening bank sampah',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      Image.asset(
                        'assets/images/login-min.png',
                        height: 308.5,
                      ),
                      LoginForm(
                        usernameController: usernameController,
                        passwordController: passwordController,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget background() {
    return ClipPath(
      clipper: CurvedBottomClipper(),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF095EA7),
              Color(0xFF2A9DF4),
            ],
          ),
        ),
        height: 320.0,
        child: const Center(
            child: Padding(
          padding: EdgeInsets.only(bottom: 50),
        )),
      ),
    );
  }
}