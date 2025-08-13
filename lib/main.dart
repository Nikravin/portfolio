import 'package:flutter/material.dart';
import 'package:portfolio/provider/theme_provider.dart';
import 'package:portfolio/screen/main_page.dart';
import 'package:provider/provider.dart';

import 'package:device_preview/device_preview.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    DevicePreview(builder: (context) => const MyApp()),
    );
}


// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => ThemeProvider())],
      builder: (context, child) {
        final provider = Provider.of<ThemeProvider>(context);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: provider.currentTheme,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: const MainPage(),
        );
      },
    );
  }
}
