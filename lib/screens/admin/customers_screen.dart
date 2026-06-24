import 'package:flutter/material.dart';

class Customer {
  final String name;
  final String email;
  final int orders;
  final String total;

  Customer({
    required this.name,
    required this.email,
    required this.orders,
    required this.total,
  });
}

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customers = [
      Customer(
        name: 'John Doe',
        email: 'john@example.com',
        orders: 5,
        total: '\$542.50',
      ),
      Customer(
        name: 'Jane Smith',
        email: 'jane@example.com',
        orders: 3,
        total: '\$289.90',
      ),
      Customer(
        name: 'Bob Johnson',
        email: 'bob@example.com',
        orders: 8,
        total: '\$924.75',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final customer = customers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(customer.name[0]),
              ),
              title: Text(customer.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(customer.email),
                  Text('${customer.orders} orders'),
                ],
              ),
              trailing: Text(
                customer.total,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B5CF6),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
