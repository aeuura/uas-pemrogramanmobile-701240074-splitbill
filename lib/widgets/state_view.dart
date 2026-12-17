import 'package:flutter/material.dart';

// Tampilan standar untuk keadaan loading, data kosong, dan galat
class StateView extends StatelessWidget {
  final IconData icon;
  final String message;
  final bool isLoading;
  final VoidCallback? onRetry;

  const StateView.loading({super.key})
      : icon = Icons.hourglass_empty,
        message = '',
        isLoading = true,
        onRetry = null;

  const StateView.empty({
    super.key,
    required this.message,
    this.icon = Icons.receipt_long_outlined,
  })  : isLoading = false,
        onRetry = null;

  const StateView.error({
    super.key,
    required this.message,
    required this.onRetry,
  })  : icon = Icons.error_outline,
        isLoading = false;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: Colors.grey),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onRetry, child: const Text('Coba Lagi')),
            ],
          ],
        ),
      ),
    );
  }
}
