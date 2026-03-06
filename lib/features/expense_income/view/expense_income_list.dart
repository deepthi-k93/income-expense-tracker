import 'package:expense_tracker/reuse_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../theme/values.dart';

class ExpenseIncomeList extends StatefulWidget {
  const ExpenseIncomeList({super.key, required String loggedUser});

  @override
  State<ExpenseIncomeList> createState() => _ExpenseIncomeListState();
}

var expenseBox = Hive.box(Values.pennyBox);

class _ExpenseIncomeListState extends State<ExpenseIncomeList>
    with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            SizedBox(height: 17.h),
            Expanded(
              child: RefreshIndicator(
                child: ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    return Text(
                      "${expenseBox.values.elementAt(index)},${expenseBox.values.length}",
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      const Divider(),
                  itemCount: expenseBox.values.length,
                ),
                onRefresh: () async {
                  await Future.delayed(Duration(seconds: 2));
                  setState(() {
                    ReuseFunctions.logPrint().i("mmm");
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
