import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";
  String itemQuantity = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  bool get quanMessage => itemQuantity.isNotEmpty;
  int get quantity => int.tryParse(itemQuantity) ?? 0;
  bool get isQuanValid => quantity >= 5 && quantity <= 10;

  String get messageItem =>
      isQuanValid ? "Valid" : "Quantity must be between 5 and 10";

  Color get messageItemColor => isQuanValid ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && isQuanValid;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    final newGrocery = Grocery(
      name: itenName,
      quantity: quantity,
      category: itemCategory,
    );

    //  2 - Send it back to the GroceryScreen and close the form
    Navigator.pop<Grocery>(context, newGrocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onQuantityChanged(String newValue) {
    setState(() {
      itemQuantity = newValue;
    });
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(label: Text('Quantity')),
            onChanged: onQuantityChanged,
          ),
          if (quanMessage)
            Text(messageItem, style: TextStyle(color: messageItemColor)),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: itemCategory,
            items: GroceryCategory.values.map((c) {
              return DropdownMenuItem(
                value: c,
                child: Row(
                  spacing: 8,
                  children: [
                    Container(width: 20, height: 20, color: c.color),
                    Text(c.label),
                  ],
                ),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                itemCategory = newValue!;
              });
            },
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
