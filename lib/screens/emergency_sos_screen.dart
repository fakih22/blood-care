import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmergencySosScreen extends StatefulWidget {
  const EmergencySosScreen({super.key});

  @override
  State<EmergencySosScreen> createState() => _EmergencySosScreenState();
}

class _EmergencySosScreenState extends State<EmergencySosScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(seconds: 1), vsync: this)..repeat(reverse: true);
    _animation = Tween<double>(begin: 1.0, end: 1.15).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.errorContainer,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: cs.onErrorContainer),
          onPressed: () => context.pop(),
        ),
        title: Text('Darurat', style: tt.titleLarge?.copyWith(color: cs.onErrorContainer, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('DARURAT', style: tt.displayLarge?.copyWith(color: cs.error, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Tekan tombol di bawah untuk mengirim sinyal SOS.', textAlign: TextAlign.center, style: tt.bodyLarge?.copyWith(color: cs.onErrorContainer)),
              const SizedBox(height: 64),
              ScaleTransition(
                scale: _animation,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: const Text('Peringatan SOS Terkirim ke Rumah Sakit Terdekat!'), backgroundColor: cs.error),
                    );
                  },
                  child: Container(
                    width: 200, height: 200,
                    decoration: BoxDecoration(
                      color: cs.error,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: cs.error.withValues(alpha: 0.5), blurRadius: 40, spreadRadius: 10)],
                    ),
                    child: const Center(child: Icon(Icons.sos, size: 80, color: Colors.white)),
                  ),
                ),
              ),
              const SizedBox(height: 64),
              Text(
                'Ini akan segera memberitahu semua pendonor terdekat dan rumah sakit terdaftar tentang permintaan darah darurat Anda.',
                textAlign: TextAlign.center,
                style: tt.labelMedium?.copyWith(color: cs.onErrorContainer),
              ),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                onPressed: () => context.pop(),
                icon: Icon(Icons.cancel_outlined, color: cs.onErrorContainer),
                label: Text('Batalkan', style: TextStyle(color: cs.onErrorContainer)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: cs.onErrorContainer.withValues(alpha: 0.5)),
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
}
