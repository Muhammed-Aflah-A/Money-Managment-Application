import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/sign_in_page_provider.dart';
import 'package:money_managment_app/widgets/google_sign_in_widget.dart';
import 'package:money_managment_app/widgets/auth_button_widget.dart';
import 'package:money_managment_app/widgets/text_form_field_widget.dart';
import 'package:provider/provider.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    final signInProvider = context.watch<SignInPageProvider>();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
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
                      'Welcome back',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sign in to keep track of your money.',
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
                        child: Column(
                          children: [
                            Form(
                              key: signInProvider.formKey,
                              child: Column(
                                children: [
                                  TextFormFieldWidget(
                                    focusNode: signInProvider.emailFocusNode,
                                    labelText: 'Email',
                                    hintText: 'Enter your email',
                                    prefixIcon: Icons.email_outlined,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    validator: signInProvider.validateEmail,
                                    onSaved: (value) {
                                      signInProvider.email = value;
                                    },
                                    onFieldSubmitted: (_) {
                                      FocusScope.of(context).requestFocus(
                                        signInProvider.passwordFocusNode,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormFieldWidget(
                                    focusNode: signInProvider.passwordFocusNode,
                                    obscureText: true,
                                    textInputAction: TextInputAction.done,
                                    labelText: 'Password',
                                    hintText: 'Enter your password',
                                    prefixIcon: Icons.lock_outline,
                                    validator: signInProvider.validatePassword,
                                    onSaved: (value) {
                                      signInProvider.password = value;
                                    },
                                    onFieldSubmitted: (_) {
                                      FocusScope.of(context).unfocus();
                                    },
                                  ),
                                  const SizedBox(height: 24),
                                  AuthButtonWidget(
                                    text: 'Sign In',
                                    isLoading: signInProvider.isLoading,
                                    onPressed: () async {
                                      final message = await signInProvider
                                          .validateAndSignIn();
                                      if (!context.mounted || message.isEmpty) {
                                        return;
                                      }
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(message),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      if (message == 'Signed in successfully') {
                                        signInProvider.formKey.currentState!
                                            .reset();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                const Expanded(child: Divider()),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    'OR',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                                const Expanded(child: Divider()),
                              ],
                            ),
                            const SizedBox(height: 20),
                            GoogleSignInWidget(
                              isLoading: signInProvider.isLoadingGoogle,
                              onPressed: () async {
                                final message = await signInProvider
                                    .googleSignIn();
                                if (!context.mounted || message.isEmpty) {
                                  return;
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(message),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, "/sign_up_page");
                          },
                          child: const Text(
                            'Sign Up',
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
