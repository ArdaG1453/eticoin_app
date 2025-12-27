// lib/constants.dart

import 'package:flutter/material.dart';

// Ana Renkler (HTML/Tailwind'den alındı)
const Color primaryColor = Color(0xFF2bee6c);
const Color backgroundLight = Color(0xFFf6f8f6);
const Color backgroundDark = Color(0xFF102216);
const Color woodBrown = Color(0xFFA0522D);
// Rengi düzelttik: FF6347
const Color brightRed = Color(0xFFFF6347); 
final Color surfaceLight = Color(0xFFF5F5DC);

// City Map için özel renkler
const Color goldColor = Color(0xFFFFD700);
const Color grassGreen = Color(0xFF7CFC00);
const Color skyBlue = Color(0xFF87CEEB);

// Global Gölge Stili
const BoxShadow customShadow = BoxShadow(
  color: Colors.black12,
  blurRadius: 8,
  offset: Offset(0, 4),
);

// Tekrarlanan İkon Bileşeni için Widget
Widget buildIconContainer(IconData icon) { // Parametre adı 'icon' olarak düzeltildi
  return Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      // ignore: deprecated_member_use
      color: primaryColor.withOpacity(0.2),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(icon, size: 24, color: Colors.black87),
  );
}