// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'OrderConfirmationPage.dart';

class OrderPage extends StatefulWidget {
  final String productTitle;

  const OrderPage({super.key, required this.productTitle});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int _method = 0; // 0 = bank card, 1 = wallet

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Order and payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle('Your order'),
            const SizedBox(height: 10),
            _OrderCard(title: widget.productTitle),

            const SizedBox(height: 20),

            const _SectionTitle('Payment method'),
            const SizedBox(height: 10),
            _PaymentCard(
              groupValue: _method,
              onChanged: (v) => setState(() => _method = v ?? 0),
            ),

            const Spacer(),

            _PayButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderConfirmationPage(
                      productTitle: widget.productTitle,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final String title;
  const _OrderCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Theme.of(context).colorScheme.primary.withOpacity(0.10),
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ready for payment',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              '\$19.99',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final int groupValue;
  final ValueChanged<int?> onChanged;

  const _PaymentCard({
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          RadioListTile<int>(
            value: 0,
            groupValue: groupValue,
            onChanged: onChanged,
            title: const Text('Bank card'),
            secondary: const Icon(Icons.credit_card),
          ),
          const Divider(height: 0),
          RadioListTile<int>(
            value: 1,
            groupValue: groupValue,
            onChanged: onChanged,
            title: const Text('Electronic wallet'),
            secondary: const Icon(Icons.account_balance_wallet),
          ),
        ],
      ),
    );
  }
}

class _PayButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _PayButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.lock_outline),
        label: const Text('Pay'),
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
