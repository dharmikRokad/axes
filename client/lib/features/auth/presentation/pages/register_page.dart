import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/glass_surface.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/auth/presentation/widgets/cosmic_auth_shell.dart';

/// Account creation screen sharing the cosmic glassmorphism design language.
class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _submitting) return;
    setState(() => _submitting = true);

    final failure = await ref.read(authProvider.notifier).register(
          email: _emailController.text,
          password: _passwordController.text,
          name: _nameController.text,
        );

    if (!mounted) return;
    setState(() => _submitting = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: context.color.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CosmicAuthShell(
      title: 'Create Account',
      subtitle: 'Start organizing your day in one place',
      footerLabel: 'Already have an account? Sign in',
      onFooterPressed: _submitting ? null : () => context.go('/login'),
      pageProgress: 1.55,
      formCard: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassTextFormField(
              controller: _nameController,
              labelText: 'Display Name (optional)',
              prefixIcon: Icons.person_outline_rounded,
              textInputAction: TextInputAction.next,
            ),
            AppSpacing.lg.vBox,
            GlassTextFormField(
              controller: _emailController,
              labelText: 'Email',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Email required' : null,
            ),
            AppSpacing.lg.vBox,
            GlassPasswordFormField(
              controller: _passwordController,
              labelText: 'Password (min 6 chars)',
              onFieldSubmitted: (_) => _submit(),
              validator: (v) => (v == null || v.length < 6)
                  ? 'Minimum 6 characters required'
                  : null,
            ),
            AppSpacing.xl.vBox,
            GlassPillButton(
              label: 'Sign Up',
              expand: true,
              isLoading: _submitting,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
