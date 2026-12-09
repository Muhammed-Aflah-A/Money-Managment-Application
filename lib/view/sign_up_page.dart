import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/sign_up_page_provider.dart';
import 'package:money_managment_app/widgets/auth_button_widget.dart';
import 'package:money_managment_app/widgets/text_form_field_widget.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    final signUpProvider = context.watch<SignUpPageProvider>();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.opaque,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Brand / header
                    Center(
                      child: Container(
                        height: 72,
                        width: 72,
                        decoration: BoxDecoration(
                          color: Colors.brown,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Icon(
                          Icons.account_balance_wallet_rounded,
                          size: 36,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Create your account',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Start tracking your money in a few seconds.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Card(
                      elevation: 0,
                      color: colors.surfaceContainerLow,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Form(
                          key: signUpProvider.formKey,
                          child: Column(
                            children: [
                              TextFormFieldWidget(
                                focusNode: signUpProvider.emailFocusNode,
                                labelText: 'Email',
                                hintText: 'Enter your email',
                                prefixIcon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                validator: signUpProvider.validateEmail,
                                onSaved: (value) {
                                  signUpProvider.email = value;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(context).requestFocus(
                                    signUpProvider.passwordFocusNode,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              TextFormFieldWidget(
                                focusNode: signUpProvider.passwordFocusNode,
                                obscureText: true,
                                textInputAction: TextInputAction.next,
                                labelText: 'Password',
                                hintText: 'Enter your password',
                                prefixIcon: Icons.lock_outline,
                                validator: signUpProvider.validatePassword,
                                onChanged: (value) {
                                  signUpProvider.password = value;
                                },
                                onSaved: (value) {
                                  signUpProvider.password = value;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(context).requestFocus(
                                    signUpProvider.confirmPasswordFocusNode,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              TextFormFieldWidget(
                                focusNode:
                                    signUpProvider.confirmPasswordFocusNode,
                                obscureText: true,
                                textInputAction: TextInputAction.done,
                                labelText: 'Confirm Password',
                                hintText: 'Re-enter your password',
                                prefixIcon: Icons.lock_outline,
                                validator:
                                    signUpProvider.validateConfirmPassword,
                                onSaved: (value) {
                                  signUpProvider.confirmPassword = value;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                              ),
                              const SizedBox(height: 24),
                              AuthButtonWidget(
                                text: 'Create Account',
                                isLoading: signUpProvider.isLoading,
                                onPressed: () async {
                                  final message = await signUpProvider
                                      .validateAndSignUp();
                                  if (!context.mounted || message.isEmpty) {
                                    return;
                                  }
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(message),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                  if (message == 'Registration successful') {
                                    Navigator.pop(context);
                                    signUpProvider.formKey.currentState!
                                        .reset();
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Sign In',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
