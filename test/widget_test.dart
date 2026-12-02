import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pm_tugas_05/main.dart';

void main() {
  testWidgets('Ikon favorit berubah ketika ditekan', (tester) async {
    await tester.pumpWidget(const DapurMedanApp());

    // Mencari ikon favorit yang belum aktif.
    final ikonBelumFavorit = find.byIcon(Icons.favorite_border).first;

    // Memastikan tombol terlihat sebelum ditekan.
    await tester.ensureVisible(ikonBelumFavorit);
    await tester.pumpAndSettle();

    // Menekan tombol favorit.
    await tester.tap(ikonBelumFavorit);
    await tester.pump();

    // Memastikan ikon berubah menjadi hati terisi.
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Memastikan SnackBar juga muncul.
    expect(find.text('Mie Gomak ditambahkan ke favorit'), findsOneWidget);
  });
}
