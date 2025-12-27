// ...existing code...
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../constants.dart';

class CityMapScreen extends StatefulWidget {
  const CityMapScreen({super.key});

  @override
  State<CityMapScreen> createState() => _CityMapScreenState();
}

class _CityMapScreenState extends State<CityMapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMapView(),
          _buildTopHUD(context),
          _buildBuildButton(),
          _buildBottomNavBar(context),
        ],
      ),
    );
  }

  Widget _buildMapView() {
    const String mapImageUrl =
        "https://lh3.googleusercontent.com/aida-public/AB6AXuBeRwk8CG5tLJQZAwKQnBo8TLpXgCeJFa4nrc_sG5uSoyJ6xslpUk5xE_8qIajxGau1i6G_3bKy2w3_a3vLQoi32VMOtIbm2CTstM3k_z6Q0PREMsLM4ea5YfUWrGmXxKi1Qp1wrUDJlDF4PqXAxO1T_kW5E-9WjIZOtOdXRVHt8QRyl2lmMKB6X4v8Jflgma5yiTPD-fTJxmBZHDsd2lSbaJNvubcq_P8Hpuhd2IVBcX4Lu-nsdy3pyZelZJ4ZKygBmNWCNGNUQ0w";

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: skyBlue,
      child: Container(
        color: grassGreen,
        child: Image.network(
          mapImageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Center(
            child: Text("Harita Yüklenemedi", style: TextStyle(color: woodBrown)),
          ),
        ),
      ),
    );
  }

  Widget _buildTopHUD(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: surfaceLight.withOpacity(0.8),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [customShadow],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuC3U7EM9Zidv8x48uII1S2zPdNguRbWrbQzkOgzeQEWF_zYJLAN_EVATNwGywEU1onibiCx-kfS1FYM3dTeJXxNs5bV11sZbPVJ4VYGufLWfq7dsG5F_BobOON427UE-EOY3jC1CcdquxAL96thMmp70aZX-70In69bnZSFE5bDZ1HkLEijjyA7CrwD-VwBEjgH-GZ-tr5Xl1b8x1OVBrxENPqf1usRWh-PmF57FldopmysXWbpmMKOlBrnpsKpezs2ZgJTCnB7XrA",
                      ),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: woodBrown, width: 2),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Level 5',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: woodBrown,
                        height: 1.0,
                      ),
                    ),
                    Text(
                      'Player123',
                      style: TextStyle(
                        fontSize: 12,
                        // ignore: deprecated_member_use
                        color: woodBrown.withOpacity(0.7),
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: goldColor.withOpacity(0.9),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [customShadow],
            ),
            child: Row(
              children: [
                Icon(Icons.toll, size: 24, color: woodBrown),
                const SizedBox(width: 8),
                const Text(
                  '1,250 ETI',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800, color: woodBrown),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBuildButton() {
    return Positioned(
      bottom: 100,
      right: 16,
      child: ElevatedButton.icon(
        onPressed: () {
          if (kDebugMode) {
            print('Build butonu tıklandı. Mağaza ekranına gidilmeli.');
          }
        },
        icon: const Icon(Icons.construction, size: 30, color: Colors.white),
        label: const Text('Build',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        style: ElevatedButton.styleFrom(
          backgroundColor: brightRed,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          elevation: 10,
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: woodBrown.withOpacity(0.95),
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(context, Icons.label, 'Etiketle', false, '/labeling'),
                _buildNavItem(context, Icons.map, 'Harita', true, '/map'),
                _buildNavItem(context, Icons.person, 'Profil', false, '/privacy'),
                _buildNavItem(context, Icons.task_alt, 'Görevler', false, '/'),
                _buildNavItem(context, Icons.settings, 'Ayarlar', false, '/privacy'),
                _buildNavItem(context, Icons.group, 'Arkadaşlar', false, '/'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      BuildContext context, IconData icon, String label, bool isSelected, String route) {
    final Color activeColor = isSelected ? Colors.white : surfaceLight;
    // ignore: deprecated_member_use
    final Color inactiveColor = isSelected ? Colors.white : surfaceLight.withOpacity(0.7);

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.of(context).pushNamed(route),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: isSelected
                ? BoxDecoration(
                    // ignore: deprecated_member_use
                    color: surfaceLight.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  )
                : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 24, color: activeColor),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: inactiveColor,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ...existing code...