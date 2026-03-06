import 'package:flutter/material.dart' hide Badge;

import 'package:expense_tracker/theme/colors.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    // int cartProducts = 0;
    return AppBar(
      backgroundColor: MyColours.bgColor,
      actionsPadding: EdgeInsets.symmetric(horizontal: 16.0),
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.menu, color: MyColours.iconsColor),
      ),
      title: Text(
        "Expense Tracking",
        style: TextStyle(
          fontStyle: FontStyle.italic,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ), // Image.asset("images/logo/expense-tracking.jpg"),

      centerTitle: true,

      actions: [],
    );
  }
}
