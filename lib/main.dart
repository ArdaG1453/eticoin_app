// lib/main.dart

import 'package:eticoin_app/screens/city_map_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'constants.dart';
import 'screens/privacy_settings_screen.dart';
import 'screens/theme_selection_screen.dart';
import 'screens/training_screen.dart';
import 'screens/help_and_support_screen.dart';
import 'screens/labeling_screen.dart'; // YENİ EKLENDİ
// ignore: depend_on_referenced_packages
// Eklendi!
// Realm paketi
import 'realm_service.dart'; // YENİ: Başlatma fonksiyonunu içerir




Future<void> main() async {// main fonksiyonu async yapıldı
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Realm Bağlantısını Başlatma
  await initializeRealm(); // YENİ: Realm'i burada başlatıyoruz

  // Firebase'i başlat
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veri Şehri Oyunu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: primaryColor,
          secondary: woodBrown, 
        ),
        scaffoldBackgroundColor: backgroundLight,
        fontFamily: 'Plus Jakarta Sans',
        appBarTheme: AppBarTheme(
          backgroundColor: backgroundLight,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
      ),
      
      // Uygulamanın başlangıç noktası Tema Seçim ekranı olacak.
      // Tema seçildikten sonra CityMapScreen'e yönlendireceğiz.
      home: ThemeSelectionScreen(
        onThemeSelected: (themeId) {
          // Bu bir simülasyondur. Gerçek uygulamada navigasyon burada yapılmalıdır.
          if (kDebugMode) {
            print('Seçilen Tema ID: $themeId');
          }
        },
      ),
      
      routes: {
        '/privacy': (context) => const PrivacySettingsScreen(),
        '/training': (context) => TrainingScreen(),
        '/map': (context) => const CityMapScreen(),
        '/help': (context) => const HelpAndSupportScreen(),
        '/labeling': (context) => const LabelingScreen(),
      },
      
    );
  }
}