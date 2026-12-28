import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'screens/welcome_page.dart';

void main() {
  runApp(const PawCareApp());
}

class PawCareApp extends StatelessWidget {
  const PawCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PawCare',
      theme: AppTheme.lightTheme,
      home: const WelcomePage(),
    );
  }
}