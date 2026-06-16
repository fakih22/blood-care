import 'package:flutter/material.dart';

class DonationHistoryScreen extends StatelessWidget {
  const DonationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('BloodCare', style: tt.headlineSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kartu Dampak
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFaf101a), Color(0xFFd32f2f)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: Stack(
                children: [
                  Positioned(right: -20, bottom: -20, child: Icon(Icons.favorite, size: 120, color: Colors.white.withValues(alpha: 0.1))),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DAMPAK SEPANJANG WAKTU', style: tt.labelMedium?.copyWith(color: Colors.white.withValues(alpha: 0.9), letterSpacing: 1.5)),
                      const SizedBox(height: 8),
                      Text('12 Nyawa Terselamatkan', style: tt.displayLarge?.copyWith(color: Colors.white)),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Donasi', style: tt.labelMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8))),
                            Text('4 Kali', style: tt.headlineSmall?.copyWith(color: Colors.white)),
                          ]),
                        )),
                        const SizedBox(width: 16),
                        Expanded(child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Gol. Darah', style: tt.labelMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8))),
                            Text('O+', style: tt.headlineSmall?.copyWith(color: Colors.white)),
                          ]),
                        )),
                      ]),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Riwayat Donasi', style: tt.headlineSmall),
              Text('Menampilkan 4 entri terakhir', style: tt.labelMedium?.copyWith(color: cs.secondary)),
            ]),
            const SizedBox(height: 16),
            _historyCard(context, 'Donor Darah Lengkap', '24 Okt 2023', 'PMI Pusat Jakarta', 'O+'),
            const SizedBox(height: 12),
            _historyCard(context, 'Donor Darah Lengkap', '12 Jul 2023', 'Unit Mobil PMI – Senayan', 'O+'),
            const SizedBox(height: 12),
            _historyCard(context, 'Donor Darah Lengkap', '05 Apr 2023', 'RS PMI Jakarta Barat', 'O+'),
            const SizedBox(height: 12),
            _historyCard(context, 'Donor Darah Lengkap', '10 Jan 2023', 'PMI Pusat Jakarta', 'O+'),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: cs.outlineVariant),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Muat donasi lebih lama', style: tt.labelMedium?.copyWith(color: cs.secondary)),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _historyCard(BuildContext context, String title, String date, String location, String bloodType) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4)],
      ),
      child: Column(children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: cs.primaryContainer.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
            child: Icon(Icons.bloodtype, color: cs.primary),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text(date, style: tt.bodyMedium?.copyWith(color: cs.secondary)),
          ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
            child: Text(bloodType, style: tt.labelMedium?.copyWith(color: cs.primary)),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          Icon(Icons.location_on, size: 18, color: cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(location, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
        ]),
        const SizedBox(height: 12),
        const Divider(),
        const SizedBox(height: 4),
        Row(children: [
          Icon(Icons.download, size: 18, color: cs.primary),
          const SizedBox(width: 8),
          Text('Unduh Sertifikat', style: tt.labelMedium?.copyWith(color: cs.primary)),
        ]),
      ]),
    );
  }
}
