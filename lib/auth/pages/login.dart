import 'package:gestari_client/shared/widgets/custom-text-field.dart';
import 'package:gestari_client/shared/widgets/gradient-button.dart';
import 'package:flutter/material.dart';
import 'package:gestari_client/auth/clipper/curved-bottom-clipper.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                      loginForm(),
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

  Widget loginForm() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextField(
            label: 'Username',
            hintText: 'Masukkan username',
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),
          const CustomTextField(
            label: 'Kata Sandi',
            hintText: 'Masukkan kata sandi',
            obscureText: true,
            enableObscureToggle: true,
          ),
          const SizedBox(height: 24),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: GradientButton(
              label: 'Masuk',
              onPressed: () {},
              height: 48,
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ],
      ),
    );
  }
}
