import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DigitalDonorCardScreen extends StatelessWidget {
  const DigitalDonorCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Kartu Donor Digital', style: tt.headlineSmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: cs.onSurface), onPressed: () => context.pop()),
        actions: [
          IconButton(icon: Icon(Icons.share_outlined, color: cs.primary), onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Berbagi kartu donor...')));
          }),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Text('Kartu Donor Aktif Anda', style: tt.bodyMedium?.copyWith(color: cs.secondary)),
              const SizedBox(height: 16),
              // Kartu Digital
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFaf101a), Color(0xFFd32f2f)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 24, offset: const Offset(0, 12))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text('BloodCare PMI', style: tt.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      const Icon(Icons.local_hospital, color: Colors.white, size: 32),
                    ]),
                    const SizedBox(height: 8),
                    Text('Kartu Pendonor Resmi', style: tt.labelMedium?.copyWith(color: Colors.white.withValues(alpha: 0.7), letterSpacing: 1.5)),
                    const SizedBox(height: 32),
                    Row(children: [
                      Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), color: Colors.white.withValues(alpha: 0.2)),
                        child: const Icon(Icons.person, size: 50, color: Colors.white),
                      ),
                      const SizedBox(width: 16),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Julian Alexander', style: tt.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('ID: 1938-4829-0012', style: tt.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8))),
                      ])),
                    ]),
                    const SizedBox(height: 32),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('GOL. DARAH', style: tt.labelSmall?.copyWith(color: Colors.white.withValues(alpha: 0.6), letterSpacing: 1.2)),
                        Text('O+', style: tt.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      ]),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text('STATUS', style: tt.labelSmall?.copyWith(color: Colors.white.withValues(alpha: 0.6), letterSpacing: 1.2)),
                        Text('Pendonor Aktif', style: tt.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      ]),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Info Tambahan
              Row(children: [
                Expanded(child: _infoCard(context, '4', 'Total Donasi', Icons.volunteer_activism, cs.primary)),
                const SizedBox(width: 16),
                Expanded(child: _infoCard(context, '24 Okt', 'Donasi Terakhir', Icons.calendar_today, cs.tertiary)),
              ]),
              const SizedBox(height: 32),
              // QR Code
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
                ),
                child: Column(children: [
                  const Icon(Icons.qr_code_2, size: 160),
                  const SizedBox(height: 16),
                  Text('Pindai di Pusat PMI Mana Saja', style: tt.bodyLarge?.copyWith(color: cs.secondary, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('QR ini berisi informasi donor Anda yang terenkripsi', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant), textAlign: TextAlign.center),
                ]),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download, color: cs.primary),
                label: Text('Unduh Kartu', style: TextStyle(color: cs.primary)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: cs.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 52),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(BuildContext context, String value, String label, IconData icon, Color color) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Column(children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(value, style: tt.headlineMedium?.copyWith(color: color, fontWeight: FontWeight.bold)),
        Text(label, style: tt.labelMedium?.copyWith(color: cs.secondary), textAlign: TextAlign.center),
      ]),
    );
  }
}
