# event_kampus_locator

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
Dampak High Accuracy vs Low Accuracy Terhadap Baterai

Aplikasi ini menyediakan dua mode akurasi lokasi:

🟦 HIGH Accuracy

Menggunakan GPS + sensor hardware.
Kelebihan:

Akurasi sangat tinggi (1–10 meter)

Kekurangan:

Menguras baterai lebih cepat (8–20% per jam)

GPS aktif terus-menerus

🟩 LOW Accuracy

Menggunakan WiFi scanning + BTS (cell tower).
Kelebihan:

Lebih hemat baterai (3–7% per jam)

Kekurangan:

Akurasi lebih rendah (30–100 meter)
esimpulan
Mode Akurasi Beban Baterai Cocok Untuk
High Accuracy 1–10 meter Boros Tracking kampus, navigasi
Low Accuracy 30–100 meter Hemat Info event di sekitar
✔ Fitur aplikasi akan mempengaruhi konsumsi baterai sebagai berikut:

Mode HIGH menghidupkan GPS → boros

Mode LOW hanya pakai WiFi/BTS → hemat

Tracking terus-menerus = baterai cepat habis

Tracking on/off diatur pengguna agar lebih efisien
