import 'package:flutter/material.dart';

class DonorFinderScreen extends StatefulWidget {
  const DonorFinderScreen({super.key});

  @override
  State<DonorFinderScreen> createState() => _DonorFinderScreenState();
}

class _DonorFinderScreenState extends State<DonorFinderScreen> {
  final List<String> golDarah = ['Semua', 'A+', 'A-', 'B+', 'B-', 'AB+', 'O+', 'O-'];
  String selectedType = 'Semua';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Cari Pendonor', style: textTheme.headlineSmall?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: colorScheme.surface,
        actions: [
          IconButton(icon: const Badge(child: Icon(Icons.notifications_outlined)), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Cari kota atau lokasi...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(color: colorScheme.primary, borderRadius: BorderRadius.circular(12)),
                  child: IconButton(icon: const Icon(Icons.tune, color: Colors.white), onPressed: () {}),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Filter Golongan Darah
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: golDarah.length,
              itemBuilder: (context, index) {
                final type = golDarah[index];
                final isSelected = type == selectedType;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(type),
                    selected: isSelected,
                    onSelected: (_) => setState(() => selectedType = type),
                    selectedColor: colorScheme.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          // Peta
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.map, size: 64, color: Colors.white),
                        const SizedBox(height: 8),
                        Text('Peta Pendonor', style: textTheme.labelMedium?.copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 50, left: 100,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: colorScheme.primary, borderRadius: BorderRadius.circular(8)),
                          child: const Text('A+', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                        Icon(Icons.location_on, color: colorScheme.primary, size: 40),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 16, right: 16,
                    child: FloatingActionButton.small(
                      onPressed: () {},
                      backgroundColor: Colors.white,
                      child: Icon(Icons.my_location, color: colorScheme.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Daftar Pendonor
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pendonor Terdekat', style: textTheme.headlineSmall),
                Text('12 pendonor ditemukan', style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildDonorCard(context, 'Sari Dewi', '1.2 km', 'Tipe A+', 'Terverifikasi', colorScheme.primary),
                const SizedBox(height: 12),
                _buildDonorCard(context, 'Budi Santoso', '1.9 km', 'Tipe O-', 'Pendonor Elite', colorScheme.tertiary),
                const SizedBox(height: 12),
                _buildDonorCard(context, 'Rina Putri', '4.0 km', 'Tipe B+', 'Mendesak', colorScheme.error),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonorCard(BuildContext context, String name, String distance, String type, String badge, Color typeColor) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.person, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Row(children: [
                      Icon(Icons.location_on, size: 14, color: colorScheme.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(distance, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                    ]),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: typeColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text(type, style: TextStyle(color: typeColor, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 4),
                  Text(badge, style: TextStyle(fontSize: 10, color: colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary, foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Hubungi'),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(color: colorScheme.secondaryContainer, borderRadius: BorderRadius.circular(8)),
                child: IconButton(icon: Icon(Icons.schedule, color: colorScheme.onSecondaryContainer), onPressed: () {}),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
