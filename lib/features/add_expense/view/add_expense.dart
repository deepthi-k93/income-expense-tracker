import 'package:expense_tracker/custom_app_bar.dart';
import 'package:expense_tracker/features/add_expense/model/category.dart';
import 'package:expense_tracker/features/expense_income/view_model/transaction_provider.dart';
import 'package:expense_tracker/theme/colors.dart';
import 'package:expense_tracker/theme/values.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

final _formKey = GlobalKey<FormState>();
String title = '';
double amount = 0.0;
String category = '';
String date = '';
var box = Hive.box(Values.pennyBox);

List<Category> data = [
  // Category(id: '0', label: " "),
  Category(id: '1', label: "Food"),
  Category(id: '2', label: 'Transportation'),
  Category(id: '3', label: 'Bills'),
];
final TextEditingController controller = TextEditingController();
Category? selected;
bool _isIncome = true;

class _AddExpenseState extends State<AddExpense> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context, listen: false);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: CustomAppBar(),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Title",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: MyColours.iconsColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: MyColours.iconsColor),
                  ),
                ),
                keyboardType: TextInputType.name,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter title';
                  }
                  return null;
                },
                onSaved: (value) {
                  title = value!;
                },
              ),
              SizedBox(height: 15),

              TextFormField(
                decoration: InputDecoration(
                  hintText: "Amount",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: MyColours.iconsColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: MyColours.iconsColor),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter amount';
                  }
                  return null;
                },
                onSaved: (value) {
                  amount = double.tryParse(value!) ?? 0.0;
                  // value!;
                },
              ),
              SizedBox(height: 15),

              DropdownMenu<Category>(
                controller: controller,
                enableFilter: false,
                enableSearch: false,
                label: const Text('Category'),
                dropdownMenuEntries: data.map((category) {
                  return DropdownMenuEntry(
                    value: category,
                    label: category.label,
                  );
                }).toList(),
                onSelected: (category) {
                  selected = category;
                },
                width: double.infinity,
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTypeButton('Income', Colors.green, true),
                  Spacer(),
                  _buildTypeButton('Expense', Colors.red, false),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
            provider.addTransaction(title, amount, selected!.label, _isIncome);
            // ReuseFunctions.logPrint().i(expense);
            // String expenseJson = jsonEncode(expense.toJson());
            //add
            // box.put(expense.id, expenseJson);
            //retrive
            // String? user1 = box.get(expense.id);
            // if (user1 == null) {
            //   return;
            // }
            // Map<String, dynamic> expenseMap =
            //     jsonDecode(user1) as Map<String, dynamic>;

            // String msg =
            //     "Expense added :${Transaction.fromJson(expenseMap).id}";

            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(
            //     content: Text(
            //       msg,
            //       softWrap: true,
            //       style: TextStyle(fontStyle: FontStyle.normal, fontSize: 20),
            //     ),
            //   ),
            // );
            Navigator.pop(context, 1);
          }
        },
        backgroundColor: Colors.green,
        child: Icon(Icons.done_outline_rounded),
      ),
    );
  }

  Widget _buildTypeButton(String label, Color color, bool isIncomeType) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(100, 50),
        backgroundColor: _isIncome == isIncomeType ? color : Colors.grey[300],
        foregroundColor: _isIncome == isIncomeType
            ? Colors.white
            : Colors.black,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: () {
        setState(() {
          _isIncome = isIncomeType;
        });
      },
      child: Text(label),
    );
  }
}
