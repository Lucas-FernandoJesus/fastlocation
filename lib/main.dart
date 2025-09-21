import 'package:flutter/material.dart';
import 'src/routes/app_routes.dart';
import 'src/modules/initial/page/splash_page.dart';
import 'src/modules/home/page/home_page.dart';
import 'src/shared/storage/app_storage.dart'; // importa o AppStorage

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Hive e abre a box 'history'
  await AppStorage.init();

  runApp(const FastLocationApp());
}

class FastLocationApp extends StatelessWidget {
  const FastLocationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FastLocation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashPage(),
        AppRoutes.home: (_) => const HomePage(),
      },
    );
  }
}
