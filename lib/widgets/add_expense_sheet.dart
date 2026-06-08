import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expenses.dart';

class AddExpenseSheet extends StatefulWidget {
  final void Function(Expense expense) onAddExpense;

  const AddExpenseSheet({super.key, required this.onAddExpense});

  @override
  State<AddExpenseSheet> createState() => _AddExpenseSheet();
}

class _AddExpenseSheet extends State<AddExpenseSheet> {
  // Controllers help us read what the user typed in each field
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  // Tracks the selected date and category
  DateTime? _selectedDate;
  Category _selectedCategory = Category.other;

  // Always dispose the controllers when the widget is removed to free memory
  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _submitForm() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());

    // Basic validation - show a snackbar if something is wrong
    if (title.isEmpty ||
        amount == null ||
        amount <= 0 ||
        _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all the fields correctly'),
        ),
      );
      return;
    }

    // Build the Expense object and then pass it to the Home screen
    widget.onAddExpense(
      Expense(
        title: title,
        amount: amount,
        date: _selectedDate!,
        category: _selectedCategory,
      ),
    );

    Navigator.pop(context); // Close the bottom sheet
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 28,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Sheet only as tall as its contents
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Add Expense',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        const SizedBox(height: 10),
          const Text(
            'Fully fill in the form to add an expense to the list...'
          ),
          const SizedBox(height: 20),

          // Title field
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 16),

          // Amount field
          TextField(
            controller: _amountController,
            decoration: InputDecoration(
              labelText: 'Amount',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 24),

          // Category dropdown + date picker side by side
          Row(
            children: [
              // Category dropdown
              Expanded(
                child: DropdownButtonFormField(
                  initialValue: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: Category.values
                      .map((cat) {
                        return DropdownMenuItem(
                          value: cat,
                          child: Row(
                            children: [
                              Icon(categoryIcons[cat], size: 10),
                              const SizedBox(width: 6),
                              Text(
                                cat.name[0].toUpperCase() +
                                    cat.name.substring(1),
                              ),
                            ],
                          ),
                        );
                      })
                      .map((item) => item)
                      .toList(),
                  onChanged: (value) => {
                    if (value != null)
                      setState(() => _selectedCategory = value),
                  },
                ),
              ),
              const SizedBox(width: 24),

              // Date picker button
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today, size: 20),
                  label: Text(
                    _selectedDate == null
                        ? 'Pick Date'
                        : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Submit button - full width
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 24),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add Expense', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
