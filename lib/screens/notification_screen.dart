import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifikasi', style: tt.headlineSmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: cs.onSurface), onPressed: () => context.pop()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _notifCard(context, icon: Icons.emergency, color: cs.error, title: 'Mendesak: Butuh O- Segera!', subtitle: 'RS Pusat membutuhkan darah O-. Golongan darah Anda cocok!', time: '5 menit lalu', isUnread: true),
          const SizedBox(height: 12),
          _notifCard(context, icon: Icons.calendar_month, color: cs.primary, title: 'Pengingat Donasi', subtitle: 'Anda sudah bisa mendonor besok di Unit Mobil PMI.', time: '2 jam lalu', isUnread: true),
          const SizedBox(height: 12),
          _notifCard(context, icon: Icons.check_circle, color: cs.tertiary, title: 'Permintaan Terpenuhi', subtitle: 'Permintaan darah Anda telah dipenuhi oleh seorang pendonor.', time: '1 hari lalu', isUnread: false),
          const SizedBox(height: 12),
          _notifCard(context, icon: Icons.emoji_events, color: Colors.amber, title: 'Pencapaian Baru!', subtitle: 'Selamat! Anda berhasil meraih lencana "Penyelamat Jiwa".', time: '3 hari lalu', isUnread: false),
        ],
      ),
    );
  }

  Widget _notifCard(BuildContext context, {required IconData icon, required Color color, required String title, required String subtitle, required String time, required bool isUnread}) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? color.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isUnread ? color.withValues(alpha: 0.3) : cs.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Text(title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
            Text(time, style: tt.labelSmall?.copyWith(color: cs.secondary)),
          ]),
          const SizedBox(height: 4),
          Text(subtitle, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
        ])),
      ]),
    );
  }
}
