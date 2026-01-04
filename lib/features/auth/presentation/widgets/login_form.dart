import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:gestari_client/shared/widgets/custom_text_field.dart';
import 'package:gestari_client/shared/widgets/gradient_button.dart';

class LoginForm extends ConsumerWidget {
  const LoginForm({super.key, required this.usernameController, required this.passwordController});

  final TextEditingController usernameController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AuthState authState = ref.watch(authProvider);

    return Container(
      margin: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            label: 'Username',
            hintText: 'Masukkan username',
            keyboardType: TextInputType.text,
            controller: usernameController,
            onChanged: (value) {
              if (authState.error != null) {
                ref.read(authProvider.notifier).resetState();
              }
            },
          ),
          const SizedBox(height: 24),
          CustomTextField(
            label: 'Kata Sandi',
            hintText: 'Masukkan kata sandi',
            obscureText: true,
            enableObscureToggle: true,
            controller: passwordController,
            onChanged: (value) {
              if (authState.error != null) {
                ref.read(authProvider.notifier).resetState();
              }
            },
          ),
          const SizedBox(height: 24),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: GradientButton(
              label: authState.isLoading ? 'Memuat...' : 'Masuk',
              onPressed: authState.isLoading ? null : () {
                ref.read(authProvider.notifier).resetState();
                ref.read(authProvider.notifier).login(
                  usernameController.text,
                  passwordController.text,
                );
              },
              height: 48,
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ],
      ),
    );
  }
}