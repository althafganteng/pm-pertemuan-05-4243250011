import 'package:material_ui/material_ui.dart';

import '../models/menu.dart';
import '../widgets/kartu_menu.dart';

class HalamanMenu extends StatelessWidget {
  const HalamanMenu({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dapur Medan'),
        centerTitle: false,
        actions: [
          PopupMenuButton<ThemeMode>(
            tooltip: 'Pengaturan tema',
            icon: const Icon(Icons.brightness_6),
            onSelected: onThemeModeChanged,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: ThemeMode.light,
                child: Row(
                  children: [
                    Icon(
                      Icons.light_mode,
                      color: themeMode == ThemeMode.light
                          ? skema.primary
                          : null,
                    ),
                    const SizedBox(width: 10),
                    const Text('Mode Terang'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    Icon(
                      Icons.dark_mode,
                      color: themeMode == ThemeMode.dark ? skema.primary : null,
                    ),
                    const SizedBox(width: 10),
                    const Text('Mode Gelap'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.system,
                child: Row(
                  children: [
                    Icon(
                      Icons.settings_suggest,
                      color: themeMode == ThemeMode.system
                          ? skema.primary
                          : null,
                    ),
                    const SizedBox(width: 10),
                    const Text('Ikuti Sistem'),
                  ],
                ),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Informasi usaha',
            onPressed: () {
              _tampilkanPesan(context, 'Selamat datang di Dapur Medan!');
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1547592180-85f173990554',
                height: 190,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 190,
                    width: double.infinity,
                    color: skema.primaryContainer,
                    child: Icon(
                      Icons.restaurant,
                      size: 70,
                      color: skema.onPrimaryContainer,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Dapur Medan',
              style: teks.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              'Cita Rasa Khas Medan dalam Setiap Sajian',
              style: teks.titleMedium?.copyWith(color: skema.primary),
            ),

            const SizedBox(height: 8),

            Text(
              'Dapur Medan menyediakan berbagai makanan '
              'khas Medan dengan cita rasa autentik, '
              'bahan berkualitas, dan harga terjangkau. '
              'Nikmati kelezatan kuliner khas Sumatera Utara '
              'bersama kami.',
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      _tampilkanPesan(
                        context,
                        'Silakan pilih menu favorit Anda!',
                      );
                    },
                    icon: const Icon(Icons.restaurant_menu),
                    label: const Text('Lihat Menu'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _tampilkanPesan(
                        context,
                        'Terima kasih telah mengunjungi kami!',
                      );
                    },
                    icon: const Icon(Icons.storefront),
                    label: const Text('Tentang Kami'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            Text(
              'Informasi Kontak',
              style: teks.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: skema.primary,
                    ),
                    title: const Text('Alamat'),
                    subtitle: const Text('Medan, Sumatera Utara'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _tampilkanPesan(context, 'Alamat: Medan, Sumatera Utara');
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone_outlined, color: skema.primary),
                    title: const Text('Telepon'),
                    subtitle: const Text('0812-3456-7890'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _tampilkanPesan(
                        context,
                        'Hubungi kami di 0812-3456-7890',
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.access_time, color: skema.primary),
                    title: const Text('Jam Operasional'),
                    subtitle: const Text('Setiap hari, 09.00 - 21.00 WIB'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _tampilkanPesan(
                        context,
                        'Kami buka setiap hari pukul 09.00-21.00 WIB',
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Menu Kami',
                  style: teks.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${daftarMenu.length} Menu',
                  style: teks.bodyMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ...daftarMenu.map(
              (menu) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: KartuMenu(menu: menu),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: TextButton.icon(
                onPressed: () {
                  _tampilkanPesan(
                    context,
                    'Terima kasih sudah memilih Dapur Medan!',
                  );
                },
                icon: const Icon(Icons.favorite_outline),
                label: const Text('Terima Kasih Telah Berkunjung'),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _tampilkanPesan(context, 'Selamat menikmati kuliner Dapur Medan!');
        },
        tooltip: 'Pesan makanan',
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
