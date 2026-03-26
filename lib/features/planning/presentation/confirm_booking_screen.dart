import 'package:flutter/material.dart';

import '../logic/planning_engine.dart';
import 'payment_screen.dart';

class ConfirmBookingScreen extends StatelessWidget {
  const ConfirmBookingScreen({super.key, required this.plan});

  final PlanResult plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              plan.destination,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Budget: ₹${plan.budget.toStringAsFixed(0)}',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Interests: ${plan.interests.join(', ')}',
              style: theme.textTheme.bodyMedium,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () async {
                final confirmedPlan = await Navigator.push<PlanResult?>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(plan: plan),
                  ),
                );
                if (confirmedPlan != null) {
                  Navigator.pop<PlanResult>(context, confirmedPlan);
                }
              },
              child: const Text('Proceed to Payment'),
            ),
          ],
        ),
      ),
    );
  }
}

