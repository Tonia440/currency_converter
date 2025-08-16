import 'package:flutter/material.dart';

class DisplayName extends StatelessWidget {
  final String name;

  const DisplayName({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1), // subtle bg tint
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: theme.colorScheme.primary, // themed border
              width: 2,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                name,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
