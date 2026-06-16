import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BloodStockScreen extends StatelessWidget {
  const BloodStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Stok Darah Live', style: tt.headlineSmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: cs.onSurface), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(Icons.info_outline, color: cs.onPrimaryContainer),
                const SizedBox(width: 12),
                Expanded(child: Text('Stok diperbarui secara real-time dari basis data rumah sakit pusat.', style: tt.bodyMedium?.copyWith(color: cs.onPrimaryContainer))),
              ]),
            ),
            const SizedBox(height: 24),
            Text('Ketersediaan Saat Ini', style: tt.headlineSmall),
            const SizedBox(height: 8),
            Text('Terakhir diperbarui: Hari ini, 21.30 WIB', style: tt.labelMedium?.copyWith(color: cs.secondary)),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: [
                _stockCard(context, 'A+', 'Aman', 145, cs.primary),
                _stockCard(context, 'O+', 'Aman', 210, cs.primary),
                _stockCard(context, 'B+', 'Rendah', 45, Colors.orange),
                _stockCard(context, 'AB+', 'Aman', 89, cs.primary),
                _stockCard(context, 'O-', 'Kritis', 12, cs.error),
                _stockCard(context, 'A-', 'Rendah', 28, Colors.orange),
                _stockCard(context, 'B-', 'Aman', 76, cs.primary),
                _stockCard(context, 'AB-', 'Kritis', 8, cs.error),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.errorContainer.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.error.withValues(alpha: 0.3)),
              ),
              child: Row(children: [
                Icon(Icons.warning_amber_rounded, color: cs.error),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Stok Kritis!', style: tt.titleMedium?.copyWith(color: cs.error, fontWeight: FontWeight.bold)),
                  Text('O- dan AB- sangat dibutuhkan. Jadwalkan donasi sekarang.', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                ])),
              ]),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity, height: 52,
              child: ElevatedButton.icon(
                onPressed: () => context.go('/requests'),
                icon: const Icon(Icons.volunteer_activism),
                label: const Text('Donasikan Darah Sekarang'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: cs.primary, foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _stockCard(BuildContext context, String type, String status, int units, Color statusColor) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(type, style: tt.headlineMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
              child: Text(status, style: tt.labelSmall?.copyWith(color: statusColor, fontWeight: FontWeight.bold)),
            ),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('$units', style: tt.headlineSmall?.copyWith(color: cs.onSurface)),
            const SizedBox(width: 4),
            Text('Kantong', style: tt.bodyMedium?.copyWith(color: cs.secondary)),
          ]),
        ],
      ),
    );
  }
}
