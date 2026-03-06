import 'package:expense_tracker/features/splash_screen/splash_screen.dart';
import 'package:expense_tracker/features/expense_income/view_model/transaction_provider.dart';
import 'package:expense_tracker/reuse_functions.dart';
import 'package:expense_tracker/theme/values.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  try {
    // var path = Directory.current.path;
    // Hive.init(path);
    WidgetsFlutterBinding.ensureInitialized();

    await Hive.initFlutter();
    await Hive.openBox(Values.userBox);
    await Hive.openBox(Values.pennyBox);
  } catch (e) {
    ReuseFunctions.logPrint().i('Exception details:\n $e');
  }
  runApp(MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TransactionProvider())],
      child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Roboto",
      ),
      home: const SplashScreen(title: 'Expenses'),
    );
  }
}
