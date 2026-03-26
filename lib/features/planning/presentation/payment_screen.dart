import 'package:flutter/material.dart';

import '../logic/planning_engine.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key, required this.plan});

  final PlanResult plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Pay for your trip to ${plan.destination}',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Total budget: ₹${plan.budget.toStringAsFixed(0)}',
              style: theme.textTheme.bodyMedium,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                // Mock successful payment
                Navigator.pop<PlanResult>(context, plan);
              },
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Pay Now'),
            ),
          ],
        ),
      ),
    );
  }
}

