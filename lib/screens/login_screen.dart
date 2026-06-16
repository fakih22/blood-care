import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;
  bool _isLoading = false;

  void _submitForm() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -80, left: -80,
            child: Container(
              width: 384, height: 384,
              decoration: BoxDecoration(
                color: colorScheme.errorContainer.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      child: Icon(Icons.local_hospital, color: colorScheme.primary, size: 40),
                    ),
                    const SizedBox(height: 16),
                    Text('BloodCare', style: textTheme.headlineLarge?.copyWith(color: colorScheme.primary)),
                    const SizedBox(height: 8),
                    Text(
                      'Bergabunglah dalam misi menyelamatkan jiwa melalui donasi darah yang tulus.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4))],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              _buildTab('Masuk', true, colorScheme, textTheme),
                              _buildTab('Daftar', false, colorScheme, textTheme),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              children: [
                                if (!_isLogin) ...[
                                  _buildTextField(label: 'Nama Lengkap', icon: Icons.person_outline, hint: 'Budi Santoso', textTheme: textTheme, colorScheme: colorScheme),
                                  const SizedBox(height: 16),
                                ],
                                _buildTextField(label: 'Alamat Email', icon: Icons.mail_outline, hint: 'nama@email.com', textTheme: textTheme, colorScheme: colorScheme),
                                const SizedBox(height: 16),
                                _buildTextField(
                                  label: _isLogin ? 'Kata Sandi' : 'Buat Kata Sandi',
                                  icon: Icons.lock_outline, hint: '••••••••',
                                  obscureText: true, textTheme: textTheme, colorScheme: colorScheme,
                                  trailing: _isLogin
                                      ? Text('Lupa Kata Sandi?', style: textTheme.labelMedium?.copyWith(color: colorScheme.primary))
                                      : null,
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity, height: 56,
                                  child: ElevatedButton(
                                    onPressed: _isLoading ? null : _submitForm,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: colorScheme.primary,
                                      foregroundColor: colorScheme.onPrimary,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                        : Text(_isLogin ? 'Masuk' : 'Buat Akun', style: textTheme.headlineSmall?.copyWith(color: colorScheme.onPrimary)),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Row(children: [
                                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text('atau lanjutkan dengan', style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
                                  ),
                                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                                ]),
                                const SizedBox(height: 16),
                                OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: Icon(Icons.g_mobiledata, size: 28, color: colorScheme.onSurface),
                                  label: const Text('Masuk dengan Google'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: colorScheme.onSurface,
                                    minimumSize: const Size(double.infinity, 52),
                                    side: BorderSide(color: colorScheme.outlineVariant),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Dengan mendaftar, Anda menyetujui\nSyarat Layanan dan Kebijakan Privasi kami',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isLoginTab, ColorScheme cs, TextTheme tt) {
    final active = _isLogin == isLoginTab;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _isLogin = isLoginTab),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: active ? cs.primary : Colors.transparent, width: 2)),
          ),
          alignment: Alignment.center,
          child: Text(label, style: tt.labelMedium?.copyWith(color: active ? cs.primary : cs.onSurfaceVariant, fontSize: 14)),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label, required IconData icon, required String hint,
    required TextTheme textTheme, required ColorScheme colorScheme,
    bool obscureText = false, Widget? trailing,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: Text(label, style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant))),
            if (trailing != null) trailing,
          ],
        ),
        TextField(
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
            prefixIcon: Icon(icon, color: colorScheme.onSurfaceVariant),
            filled: true, fillColor: const Color(0xFFf5f3f3),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colorScheme.primary, width: 2)),
          ),
        ),
      ],
    );
  }
}
