import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:subscription_demo/pages/splash_screen.dart';
import 'package:subscription_demo/services/subscription_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (context) => SubscriptionManager(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: SplashScreen(),
    );
  }
}
