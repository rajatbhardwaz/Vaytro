import 'package:flutter/material.dart';

import '../data/mock_plans.dart';
import '../logic/planning_engine.dart';
import 'result_screen.dart';

class PlanningScreen extends StatefulWidget {
  const PlanningScreen({super.key});

  @override
  State<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends State<PlanningScreen> {
  String? _selectedDestination;
  double _budget = 25000;
  final Set<String> _selectedInterests = {};
  final _engine = PlanningEngine();

  Future<void> _onGeneratePlan() async {
    if (_selectedDestination == null || _selectedDestination!.isEmpty) return;
    final plan = await _engine.generate(
      destination: _selectedDestination!,
      budget: _budget,
      interests: _selectedInterests.toList(),
    );
    final confirmedPlan = await Navigator.push<PlanResult?>(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(plan: plan),
      ),
    );

    if (!mounted) return;
    if (confirmedPlan != null) {
      Navigator.pop<PlanResult>(context, confirmedPlan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Planning'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            _buildSectionTitle(theme, 'Location (mock)'),
            const SizedBox(height: 8),
            Text(
              'Your location: Mumbai, India',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(theme, 'Destination'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedDestination,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              hint: const Text('Select destination'),
              items: MockPlans.destinations
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedDestination = v),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(theme, 'Date (placeholder)'),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_today, size: 18),
              label: const Text('Select dates'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(theme, 'Budget'),
            const SizedBox(height: 8),
            Text(
              '₹${_budget.toInt()}',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: _budget,
              min: 5000,
              max: 100000,
              divisions: 19,
              label: '₹${_budget.toInt()}',
              onChanged: (v) => setState(() => _budget = v),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(theme, 'Interests'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MockPlans.interests.map((interest) {
                final isSelected = _selectedInterests.contains(interest);
                return FilterChip(
                  label: Text(interest),
                  selected: isSelected,
                  onSelected: (v) {
                    setState(() {
                      if (v) {
                        _selectedInterests.add(interest);
                      } else {
                        _selectedInterests.remove(interest);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _onGeneratePlan,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Generate Plan'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String text) {
    return Text(
      text,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
