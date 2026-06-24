import 'package:flutter/material.dart';
import '../../models/order.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      Order(
        id: '1',
        userId: '1',
        items: [],
        total: 14999.00,
        status: OrderStatus.shipped,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Order(
        id: '2',
        userId: '2',
        items: [],
        total: 11499.00,
        status: OrderStatus.processing,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Order(
        id: '3',
        userId: '3',
        items: [],
        total: 28448.00,
        status: OrderStatus.delivered,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color statusColor;
          switch (order.status) {
            case OrderStatus.pending:
              statusColor = Colors.orange;
              break;
            case OrderStatus.processing:
              statusColor = Colors.blue;
              break;
            case OrderStatus.shipped:
              statusColor = Colors.purple;
              break;
            case OrderStatus.delivered:
              statusColor = Colors.green;
              break;
            case OrderStatus.cancelled:
              statusColor = Colors.red;
              break;
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text('Order #${order.id}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${order.createdAt.month}/${order.createdAt.day}/${order.createdAt.year}',
                  ),
                  Text(
                    'KSh ${order.total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.status.name.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => _OrderDetailsDialog(order: order),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _OrderDetailsDialog extends StatefulWidget {
  final Order order;

  const _OrderDetailsDialog({required this.order});

  @override
  State<_OrderDetailsDialog> createState() => _OrderDetailsDialogState();
}

class _OrderDetailsDialogState extends State<_OrderDetailsDialog> {
  late OrderStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.order.status;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Order #${widget.order.id}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total: KSh ${widget.order.total.toStringAsFixed(2)}'),
          const SizedBox(height: 16),
          const Text('Status:'),
          const SizedBox(height: 8),
          DropdownButtonFormField<OrderStatus>(
            value: _selectedStatus,
            items: OrderStatus.values.map((status) {
              return DropdownMenuItem(
                value: status,
                child: Text(status.name.toUpperCase()),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedStatus = value!;
              });
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Order status updated')),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B5CF6),
          ),
          child: const Text('Update Status'),
        ),
      ],
    );
  }
}
