import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../core/utils/validators.dart';
import '../../data/providers/auth_provider.dart';
import '../../app_router.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/error_message.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _email = '';
  String _password = '';
  // removed unused _confirmPassword field (we validate confirm password against _password)

  void _submit() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final success = await authProvider.signUp(
      _email.trim(),
      _password,
      _name.trim(),
    );
    if (success) {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRouter.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.signup)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1542831371-d531d36971e6?auto=format&fit=crop&w=200&q=80',
                height: 120,
              ),
              const SizedBox(height: 24),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      key: const Key('nameField'),
                      decoration: const InputDecoration(
                        labelText: AppStrings.name,
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (!Validators.isNotEmpty(value)) {
                          return AppStrings.fieldRequired;
                        }
                        return null;
                      },
                      onSaved: (value) => _name = value!.trim(),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('emailField'),
                      decoration: const InputDecoration(
                        labelText: AppStrings.email,
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (!Validators.isNotEmpty(value)) {
                          return AppStrings.fieldRequired;
                        }
                        if (!Validators.isValidEmail(value!.trim())) {
                          return AppStrings.invalidEmail;
                        }
                        return null;
                      },
                      onSaved: (value) => _email = value!.trim(),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('passwordField'),
                      decoration: const InputDecoration(
                        labelText: AppStrings.password,
                        prefixIcon: Icon(Icons.lock),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (!Validators.isNotEmpty(value)) {
                          return AppStrings.fieldRequired;
                        }
                        if (!Validators.isValidPassword(value!)) {
                          return AppStrings.passwordTooShort;
                        }
                        return null;
                      },
                      onSaved: (value) => _password = value!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('confirmPasswordField'),
                      decoration: const InputDecoration(
                        labelText: AppStrings.confirmPassword,
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (!Validators.isNotEmpty(value)) {
                          return AppStrings.fieldRequired;
                        }
                        if (value != _password) {
                          return AppStrings.passwordsDontMatch;
                        }
                        return null;
                      },
                      onSaved: (_) {},
                    ),
                    const SizedBox(height: 24),
                    if (authProvider.error != null)
                      ErrorMessage(
                        message: authProvider.error!,
                        onRetry: () {},
                      ),
                    if (authProvider.isLoading)
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    if (!authProvider.isLoading)
                      CustomElevatedButton(
                        text: AppStrings.signup,
                        onPressed: _submit,
                      ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed('/');
                      },
                      child: const Text(AppStrings.alreadyHaveAccount),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
