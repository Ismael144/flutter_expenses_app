import 'package:flutter/material.dart';

enum Category { food, transport, entertainment, shopping, health, other }

const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.transport: Icons.motorcycle,
  Category.shopping: Icons.local_grocery_store,
  Category.entertainment: Icons.tv,
  Category.health: Icons.local_hospital,
  Category.other: Icons.attach_money,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = DateTime.now().microsecondsSinceEpoch.toString();

  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }
}
