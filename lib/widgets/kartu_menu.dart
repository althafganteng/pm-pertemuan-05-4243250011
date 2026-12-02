import 'package:material_ui/material_ui.dart';

import '../models/menu.dart';
import 'tombol_favorit.dart';

class KartuMenu extends StatelessWidget {
  const KartuMenu({super.key, required this.menu});

  final Menu menu;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: skema.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.restaurant,
                size: 32,
                color: skema.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.nama,
                    style: teks.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Chip(
                    label: Text(menu.kategori),
                    visualDensity: VisualDensity.compact,
                  ),

                  Text(
                    menu.deskripsi,
                    style: teks.bodySmall?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    menu.harga,
                    style: teks.titleSmall?.copyWith(
                      color: skema.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            TombolFavorit(namaMenu: menu.nama),
          ],
        ),
      ),
    );
  }
}
