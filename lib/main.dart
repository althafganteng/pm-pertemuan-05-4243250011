import 'package:material_ui/material_ui.dart';

import 'screens/halaman_menu.dart';

void main() {
  runApp(const DapurMedanApp());
}

class DapurMedanApp extends StatefulWidget {
  const DapurMedanApp({super.key});

  @override
  State<DapurMedanApp> createState() => _DapurMedanAppState();
}

class _DapurMedanAppState extends State<DapurMedanApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _ubahTema(ThemeMode temaBaru) {
    setState(() {
      _themeMode = temaBaru;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dapur Medan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB76E32)),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB76E32),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      home: HalamanMenu(themeMode: _themeMode, onThemeModeChanged: _ubahTema),
    );
  }
}
