import 'package:material_ui/material_ui.dart';

import '../features/home/home_page.dart';

/// Root widget of the Mizan application.
class MizanApp extends StatelessWidget {
  const MizanApp({super.key});

  static const String appName = 'Mizan';

  /// Brand seed colour. Full design tokens are introduced in the design system
  /// step.
  static const Color brandSeed = Color(0xFF0B7A5A);

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: brandSeed,
    );

    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
