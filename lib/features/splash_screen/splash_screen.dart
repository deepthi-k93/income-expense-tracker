import 'dart:async';
import 'dart:convert';

import 'package:expense_tracker/features/home/view/home_screen.dart';
import 'package:expense_tracker/features/user/login/view/login_screen.dart';
import 'package:expense_tracker/features/user/register/model/user_model.dart';
import 'package:expense_tracker/reuse_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_tracker/theme/colors.dart';
import 'package:expense_tracker/theme/values.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required String title});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

bool userIsLoggedIn = false;
var logger = ReuseFunctions.logPrint();

class _SplashScreenState extends State<SplashScreen> {
  var box = Hive.box(Values.userBox);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) => homeOrLogin());
  }

  Future<void> homeOrLogin() async {
    Iterable<dynamic> keys = box.keys;
    logger.i(keys);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    userIsLoggedIn = prefs.containsKey("loggedIn");

    Timer(Duration(seconds: 10), () {
      if (userIsLoggedIn) {
        String? user = prefs.getString("loggedInUser").toString();

        String? user1 = box.get(user);

        if (user1 == null) {
          return;
        } else {
          logger.i(user1);
        }
        Map<String, dynamic> userMap =
            jsonDecode(user1) as Map<String, dynamic>;
        var userName = UserModel.fromJson(userMap).username;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(loggedUser: userName),
          ),
        );
      } else {
        // Call setState() or update state here

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 640),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: MyColours.bgColor,
            body: Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Image.asset(
                  "images/logo/expense-tracking.jpg",
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
