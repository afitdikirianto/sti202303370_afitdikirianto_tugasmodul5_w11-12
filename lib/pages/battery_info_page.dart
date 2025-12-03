import 'package:flutter/material.dart';

class BatteryInfoPage extends StatelessWidget {
  const BatteryInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Info Akurasi & Baterai")),
      backgroundColor: theme.colorScheme.background,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Dampak High Accuracy vs Low Accuracy",
              style: theme.textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "HIGH Accuracy:\n"
              "- Menggunakan GPS + sensor hardware\n"
              "- Akurat hingga 1–10 meter\n"
              "- Lebih boros baterai (8–20% per jam)\n",
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Text(
              "LOW Accuracy:\n"
              "- Menggunakan WiFi + BTS\n"
              "- Akurasi 30–100 meter\n"
              "- Lebih hemat baterai (3–7% per jam)\n",
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Text(
              "Kesimpulan:\n"
              "• HIGH cocok untuk tracking / navigasi\n"
              "• LOW cocok untuk penggunaan ringan\n",
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
