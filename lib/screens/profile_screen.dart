import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('BloodCare', style: tt.headlineSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () => context.push('/settings')),
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => context.push('/notifications')),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Foto Profil
            Center(child: Column(children: [
              GestureDetector(
                onTap: () => context.push('/digital-card'),
                child: Stack(children: [
                  Container(
                    width: 128, height: 128,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: cs.surfaceContainerHighest, width: 4), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)], color: Colors.grey.shade300),
                    child: const Icon(Icons.person, size: 80, color: Colors.white),
                  ),
                  Positioned(bottom: 0, right: 0, child: Container(
                    decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
                    child: IconButton(icon: const Icon(Icons.qr_code, color: Colors.white, size: 20), onPressed: () => context.push('/digital-card'), padding: const EdgeInsets.all(8), constraints: const BoxConstraints()),
                  )),
                ]),
              ),
              const SizedBox(height: 16),
              Text('Julian Alexander', style: tt.headlineMedium),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(16)),
                  child: Row(children: [
                    Icon(Icons.bloodtype, size: 16, color: cs.onPrimaryContainer),
                    const SizedBox(width: 4),
                    Text('A Positif (A+)', style: tt.labelMedium?.copyWith(color: cs.onPrimaryContainer)),
                  ]),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(color: Colors.blue.shade100, borderRadius: BorderRadius.circular(16)),
                  child: Text('Pendonor Emas', style: tt.labelMedium?.copyWith(color: cs.tertiary)),
                ),
              ]),
            ])),
            const SizedBox(height: 24),

            // Statistik
            Row(children: [
              Expanded(child: _statCard(context, Icons.volunteer_activism, cs.primary, 'Donasi', '12', 'Nyawa Terselamatkan')),
              const SizedBox(width: 16),
              Expanded(child: _statCard(context, Icons.military_tech, cs.tertiary, 'Poin', '2.450', 'Total Diraih')),
            ]),
            const SizedBox(height: 24),

            // Data Pribadi
            _menuSection(context, 'Data Pribadi', Icons.person, [
              _menuItem(context, 'Email', 'julian.a@contoh.com'),
              _menuItem(context, 'Nomor Telepon', '+62 812-3456-7890', isLast: true),
            ]),
            const SizedBox(height: 16),
            _menuSection(context, 'Info Medis', Icons.medical_information, [
              _menuItem(context, 'Riwayat Kesehatan', 'Terakhir diperiksa 2 bulan lalu'),
              _menuItem(context, 'Alergi & Pantangan', 'Tidak ada alergi yang diketahui', isLast: true),
            ]),
            const SizedBox(height: 16),
            _menuSection(context, 'Kontak Darurat', Icons.emergency_share, [
              ListTile(
                leading: CircleAvatar(backgroundColor: cs.primaryContainer.withValues(alpha: 0.2), child: Text('SR', style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold))),
                title: const Text('Siti Rahayu'),
                subtitle: const Text('Pasangan • +62 813-9876-5432'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 16),
            _pointsSection(context, cs, tt),
            const SizedBox(height: 24),

            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.help_outline),
              label: const Text('Bantuan & Dukungan'),
              style: TextButton.styleFrom(foregroundColor: cs.secondary),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context.go('/login'),
              icon: const Icon(Icons.logout),
              label: const Text('Keluar'),
              style: OutlinedButton.styleFrom(
                foregroundColor: cs.error,
                side: BorderSide(color: cs.errorContainer),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size(double.infinity, 56),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _statCard(BuildContext context, IconData icon, Color iconColor, String label, String value, String unit) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(icon, size: 18, color: iconColor), const SizedBox(width: 8), Text(label, style: tt.labelMedium?.copyWith(color: cs.secondary))]),
        const SizedBox(height: 8),
        Text(value, style: tt.displayLarge?.copyWith(color: iconColor)),
        Text(unit, style: tt.bodyMedium?.copyWith(color: cs.secondary)),
      ]),
    );
  }

  Widget _menuSection(BuildContext context, String title, IconData icon, List<Widget> children) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12)]),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.3), borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
          child: Row(children: [
            Icon(icon, color: cs.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
        ...children,
      ]),
    );
  }

  Widget _menuItem(BuildContext context, String title, String subtitle, {bool isLast = false}) {
    return Column(children: [
      ListTile(
        title: Text(title, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Theme.of(context).colorScheme.secondary)),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
      if (!isLast) const Divider(height: 1),
    ]);
  }

  Widget _pointsSection(BuildContext context, ColorScheme cs, TextTheme tt) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12)]),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.3), borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(children: [
              Icon(Icons.emoji_events, color: cs.onSurfaceVariant),
              const SizedBox(width: 8),
              Text('Poin & Pencapaian', style: tt.titleMedium?.copyWith(color: cs.onSurfaceVariant)),
            ]),
            Text('Tukarkan', style: tt.labelMedium?.copyWith(color: cs.primary)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _badge(context, Icons.star, 'Tetes Pertama', cs.tertiary, true),
            _badge(context, Icons.favorite, 'Penyelamat Jiwa', cs.primary, true),
            _badge(context, Icons.group_add, 'Duta PMI', Colors.grey, false),
            _badge(context, Icons.verified, 'Tersertifikasi', Colors.grey, false),
          ]),
        ),
      ]),
    );
  }

  Widget _badge(BuildContext context, IconData icon, String label, Color color, bool active) {
    return Column(children: [
      Container(
        width: 56, height: 56,
        decoration: BoxDecoration(color: active ? color.withValues(alpha: 0.1) : Colors.grey.shade100, shape: BoxShape.circle),
        child: Icon(icon, color: active ? color : Colors.grey, size: 28),
      ),
      const SizedBox(height: 8),
      Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.secondary), textAlign: TextAlign.center),
    ]);
  }
}
