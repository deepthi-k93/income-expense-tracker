import 'package:expense_tracker/custom_app_bar.dart';
import 'package:expense_tracker/features/add_expense/view/add_expense.dart';
import 'package:expense_tracker/features/expense_income/view_model/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../../../theme/values.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.loggedUser});
  final String loggedUser;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

var expenseBox = Hive.box(Values.pennyBox);

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    // Unregister the observer
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TransactionProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(80),
            child: CustomAppBar(),
          ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _customCard('Income', provider.totalIncome, Colors.green),
                    _customCard('Expense', provider.totalExpense, Colors.red),
                    _customCard('Balance', provider.balance, Colors.blue),
                  ],
                ),
              ),
              Divider(color: Colors.blue[800]),
              Expanded(
                child: provider.transaction.isEmpty
                    ? Center(child: Text('No transaction yet!'))
                    : ListView.builder(
                        itemCount: provider.transaction.length,
                        itemBuilder: (context, index) {
                          final t = provider.transaction[index];
                          final amount = (t['amount'] as num)
                              .toDouble(); // SAFE
                          return ListTile(
                            title: Text(t['title']),
                            subtitle: Text(t['date'].split('T')[0]),
                            trailing: Text(
                              '${t['isIncome'] ? '+' : '-'}Rs.${amount.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: t['isIncome']
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            onLongPress: () =>
                                provider.deleteTransaction(index),
                          );
                        },
                      ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddExpense()),
              );
            },
            backgroundColor: Colors.blue[50],
            child: Icon(Icons.add, color: Colors.blue[800]),
          ),
        );
      },
    );
  }

  /*Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            SizedBox(height: 17.h),
            Expanded(
              child: RefreshIndicator(
                child: ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      color: Colors.grey,
                      margin: EdgeInsetsGeometry.all(10),
                      child:Table(children: [TableRow(children: [Text({expenseBox.values.elementAt(index) as Transaction}.),Text(
                        "${expenseBox.values.elementAt(index)}",
                      ),])],) 
                      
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
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddExpense()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
*/

  Widget _customCard(String title, double amount, Color color) {
    return Card(
      color: Colors.grey[100],
      child: Container(
        padding: EdgeInsets.all(12),
        width: 100,
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Rs.${amount.toStringAsFixed(2)}',
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
