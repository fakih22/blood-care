import 'package:flutter/material.dart';

class BloodRequestScreen extends StatefulWidget {
  const BloodRequestScreen({super.key});

  @override
  State<BloodRequestScreen> createState() => _BloodRequestScreenState();
}

class _BloodRequestScreenState extends State<BloodRequestScreen> {
  String? emergencyLevel = 'tinggi';
  bool _isLoading = false;

  void _submitRequest() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Permintaan Berhasil Dikirim!')]),
          backgroundColor: Theme.of(context).colorScheme.tertiary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('BloodCare', style: tt.headlineSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
        backgroundColor: cs.surface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Progres Permintaan', style: tt.labelMedium?.copyWith(color: cs.secondary)),
              Text('Langkah 1 dari 1', style: tt.labelMedium?.copyWith(color: cs.primary)),
            ]),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: 1.0, backgroundColor: cs.surfaceContainerHighest, color: cs.primary, borderRadius: BorderRadius.circular(4)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Formulir Permintaan Darah', style: tt.headlineSmall),
                  const SizedBox(height: 4),
                  Text('Isi data dengan akurat agar kami bisa menemukan pendonor yang tepat dengan cepat.', style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 24),
                  Text('Nama Pasien', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  _field(hint: 'Masukkan nama lengkap', cs: cs),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Golongan Darah', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(filled: true, fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
                        hint: const Text('Pilih'),
                        items: ['A+','A-','B+','B-','AB+','AB-','O+','O-'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        onChanged: (v) {},
                      ),
                    ])),
                    const SizedBox(width: 16),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Jumlah (Kantong)', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      _field(hint: 'cth. 2', keyboardType: TextInputType.number, cs: cs),
                    ])),
                  ]),
                  const SizedBox(height: 16),
                  Text('Nama Rumah Sakit', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  TextField(decoration: InputDecoration(hintText: 'Cari rumah sakit...', prefixIcon: const Icon(Icons.local_hospital), filled: true, fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
                  const SizedBox(height: 16),
                  Text('Tingkat Darurat', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Row(children: [
                    _emergencyBtn('Rendah', 'rendah', cs),
                    const SizedBox(width: 8),
                    _emergencyBtn('Sedang', 'sedang', cs),
                    const SizedBox(width: 8),
                    _emergencyBtn('Tinggi', 'tinggi', cs),
                    const SizedBox(width: 8),
                    _emergencyBtn('SOS', 'sos', cs),
                  ]),
                  const SizedBox(height: 24),
                  Text('Dokumen Medis (Opsional)', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity, padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: cs.surface, border: Border.all(color: cs.outlineVariant), borderRadius: BorderRadius.circular(16)),
                    child: Column(children: [
                      Icon(Icons.upload_file, size: 40, color: cs.outline),
                      const SizedBox(height: 8),
                      Text('Klik untuk unggah file', style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                      Text('PDF, JPG, PNG maks. 5MB', style: tt.labelSmall?.copyWith(color: cs.outline)),
                    ]),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity, height: 56,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _submitRequest,
                      style: ElevatedButton.styleFrom(backgroundColor: cs.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      icon: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.send),
                      label: Text(_isLoading ? 'Memproses...' : 'Kirim Permintaan', style: tt.titleMedium?.copyWith(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: cs.tertiaryContainer.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16), border: Border.all(color: cs.tertiaryContainer.withValues(alpha: 0.2))),
              child: Row(children: [
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: cs.tertiaryContainer, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.info, color: Colors.white)),
                const SizedBox(width: 16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Jaminan Kerahasiaan', style: tt.labelMedium?.copyWith(color: cs.tertiary, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Data kesehatan Anda dienkripsi dan hanya dibagikan kepada pendonor terverifikasi.', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                ])),
              ]),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _field({required String hint, TextInputType? keyboardType, required ColorScheme cs}) {
    return TextField(
      keyboardType: keyboardType,
      decoration: InputDecoration(hintText: hint, filled: true, fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
    );
  }

  Widget _emergencyBtn(String label, String value, ColorScheme cs) {
    bool sel = emergencyLevel == value;
    Color bg = cs.surfaceContainerHighest.withValues(alpha: 0.5);
    Color border = cs.outlineVariant;
    Color text = cs.onSurface;
    if (sel) {
      if (value == 'rendah') { bg = cs.tertiaryContainer; border = cs.tertiaryContainer; text = Colors.white; }
      else if (value == 'sedang') { bg = cs.secondaryContainer; border = cs.secondary; text = cs.onSecondaryContainer; }
      else if (value == 'tinggi') { bg = cs.primaryContainer; border = cs.primary; text = cs.onPrimaryContainer; }
      else { bg = cs.error; border = cs.error; text = cs.onError; }
    }
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => emergencyLevel = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: bg, border: Border.all(color: border, width: sel && value == 'sos' ? 2 : 1), borderRadius: BorderRadius.circular(12)),
          alignment: Alignment.center,
          child: Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: text, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
        ),
      ),
    );
  }
}
