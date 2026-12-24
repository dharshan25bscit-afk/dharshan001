import 'package:flutter/material.dart';
import 'services/progress_store.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = ProgressStore();
  await store.load();
  runApp(ShieldaApp(store: store));
}

class ShieldaApp extends StatelessWidget {
  final ProgressStore store;

  const ShieldaApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        return MaterialApp(
          title: 'SHIELDA',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: store.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: ResponsiveShell(store: store),
        );
      },
    );
  }
}
