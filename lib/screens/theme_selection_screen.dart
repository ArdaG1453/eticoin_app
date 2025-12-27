// lib/screens/theme_selection_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';
// Yönlendirme için import

class GameTheme {
  final String id;
  final String title;
  final String description;
  final String imageUrl;

  GameTheme({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

final List<GameTheme> availableThemes = [
  GameTheme(
    id: 'village',
    title: 'Köy Teması',
    description: 'Doğayla iç içe, huzurlu bir başlangıç yap. Kendi çiftliğini kur ve ETI\'lerini toprağın bereketiyle kazan!',
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDlxe-heR8RJigzOkj4vo1xPMrnKnQQJ6THRse8ahSmtgMqj-VNPwlZhS8hQJFjU-Qro5dwzTjw_PWGeSckCV7qtrpd3kB86HfdzVGdGCoaEs9ZBIdSMmEDgWq-ZgYEf9fiwaY0Y9x7-OsY9IKJLjXzKZyCv2-3P42cwz1pE6y9JwBAzF56SVVv2FNLmcpDMI1I5Xw6pt4JKLSaQEaHOlB8G1J0K4wZx3r-2I3honsdonzV60xpI8OIhjN_BN_tc4IzsOfBwZFxX3E',
  ),
  GameTheme(
    id: 'city',
    title: 'Şehir Teması',
    description: 'Şehrin dinamik enerjisiyle büyü. Modern binalar inşa et ve ETI\'lerinle metropolünü yönet!',
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAwILTPQlXIsB-FdvN3aKfeXZ3OjWxPZ6_EkIsS464w6FmW-SjHCjD6jp9FeVuygZEP8jUwypjU8SqciYpCclARib5NPtcxMD_YxkSrDPh4U5wZUq8NT5F32zwRTNTYsPyDQTAKUZoc3HLgFvqneFJWTDEJ7-99bj3BByuNO4WbPjP8oZZUtEUGbZ5SyVvPBUdKFHVw-5UrN32lQ6Ry-IKw-jEWV6IGX4KIveYx1SFO54hgR089aNetqa8DWQy32cP9dmzaRAwWHGs',
  ),
];

class ThemeSelectionScreen extends StatelessWidget {
  final Function(String themeId) onThemeSelected;
  
  const ThemeSelectionScreen({super.key, required this.onThemeSelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              
              LayoutBuilder(
                builder: (context, constraints) {
                  return constraints.maxWidth > 800
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: availableThemes.map((theme) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: _buildThemeCard(context, theme),
                            ),
                          )).toList(),
                        )
                      : Column(
                          children: availableThemes.map((theme) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                            child: _buildThemeCard(context, theme),
                          )).toList(),
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const Text(
          'Macerana Başla!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        const SizedBox(height: 12),
        Text(
          'Kendi dünyanı seçerek macerana ilk adımı at.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildThemeCard(BuildContext context, GameTheme theme) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          onThemeSelected(theme.id);
          // Seçim sonrası Harita ekranına yönlendirme
          Navigator.pushReplacementNamed(context, '/map');
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              child: Image.network(
                theme.imageUrl,
                height: 200, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey.shade300,
                  child: const Center(child: Icon(Icons.broken_image, size: 40)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(theme.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
                  const SizedBox(height: 8),
                  Text(theme.description, style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        onThemeSelected(theme.id);
                        Navigator.pushReplacementNamed(context, '/map');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                      ),
                      child: Text(
                        '${theme.title.split(' ').first}i Seç',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}