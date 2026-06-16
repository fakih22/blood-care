import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pengaturan', style: tt.headlineSmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: cs.onSurface), onPressed: () => context.pop()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _sectionHeader(context, 'Akun'),
          _tile(context, 'Edit Profil', Icons.person_outline),
          _tile(context, 'Ganti Kata Sandi', Icons.lock_outline),
          const SizedBox(height: 24),
          _sectionHeader(context, 'Preferensi'),
          SwitchListTile(
            title: Text('Notifikasi Push', style: tt.titleMedium),
            secondary: Icon(Icons.notifications_active, color: cs.primary),
            value: true, onChanged: (v) {},
            activeColor: cs.primary,
          ),
          SwitchListTile(
            title: Text('Layanan Lokasi', style: tt.titleMedium),
            secondary: Icon(Icons.location_on, color: cs.tertiary),
            value: true, onChanged: (v) {},
            activeColor: cs.primary,
          ),
          SwitchListTile(
            title: Text('Mode Gelap', style: tt.titleMedium),
            secondary: Icon(Icons.dark_mode, color: cs.secondary),
            value: false, onChanged: (v) {},
            activeColor: cs.primary,
          ),
          const SizedBox(height: 24),
          _sectionHeader(context, 'Bahasa'),
          _tile(context, 'Bahasa: Indonesia 🇮🇩', Icons.language),
          const SizedBox(height: 24),
          _sectionHeader(context, 'Dukungan'),
          _tile(context, 'Pusat Bantuan', Icons.help_outline),
          _tile(context, 'Kebijakan Privasi', Icons.privacy_tip_outlined),
          _tile(context, 'Syarat & Ketentuan', Icons.description_outlined),
          const SizedBox(height: 24),
          _sectionHeader(context, 'Tentang'),
          _tile(context, 'Versi Aplikasi 1.0.0', Icons.info_outline),
          _tile(context, 'Nilai Aplikasi', Icons.star_outline),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }

  Widget _tile(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
