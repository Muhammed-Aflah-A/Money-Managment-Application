import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:money_managment_app/authentication/auth_gate.dart';
import 'package:money_managment_app/firebase_options.dart';
import 'package:money_managment_app/model/transaction_model.dart';
import 'package:money_managment_app/notifier/profile_page_provider.dart';
import 'package:money_managment_app/notifier/sign_in_page_provider.dart';
import 'package:money_managment_app/notifier/sign_up_page_provider.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/view/home_page.dart';
import 'package:money_managment_app/view/profile_page.dart';
import 'package:money_managment_app/view/sign_in_page.dart';
import 'package:money_managment_app/view/sign_up_page.dart';
import 'package:money_managment_app/view/transaction_details_page.dart';
import 'package:money_managment_app/view/transaction_page.dart';
import 'package:money_managment_app/view/transactions_page.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SignInPageProvider()),
        ChangeNotifierProvider(create: (context) => SignUpPageProvider()),
        ChangeNotifierProvider(create: (context) => ProfilePageProvider()),
        ChangeNotifierProvider(create: (context) => TransactionProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => AuthGate(),
        "/sign_in_page": (context) => SignInPage(),
        "/sign_up_page": (context) => SignUpPage(),
        "/home_page": (context) => HomePage(),
        "/profile_page": (context) => ProfilePage(),
        '/add-income': (context) =>
            TransactionPage(transactionType: TransactionType.income),
        '/add-expense': (context) =>
            TransactionPage(transactionType: TransactionType.expense),
        '/transactions_page': (context) => TransactionsPage(),
        '/transaction-details': (context) => TransactionDetailsPage(),
      },
    );
  }
}
