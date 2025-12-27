// lib/screens/privacy_settings_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PrivacySettingsScreenState createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _showOnlineStatus = true;
  String _profileVisibility = 'Herkes';
  bool _anonymousDataSharing = true;
  bool _friendRequestNotifications = true;
  bool _cityEventNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Gizlilik Ayarları', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSettingsSection(
              title: 'Hesap Görünürlüğü',
              children: [
                _buildSwitchSetting(
                  icon: Icons.visibility,
                  title: 'Çevrimiçi Durumunu Göster',
                  value: _showOnlineStatus,
                  onChanged: (val) => setState(() => _showOnlineStatus = val),
                ),
                const Divider(color: Colors.grey, height: 1),
                _buildNavigationSetting(
                  icon: Icons.group,
                  title: 'Profil Görünürlüğü',
                  subtitle: _profileVisibility,
                  onTap: () async {
                    final newVisibility = await _showVisibilityDialog(context);
                    if (newVisibility != null) {
                      setState(() => _profileVisibility = newVisibility);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSettingsSection(
              title: 'Veri ve Analitik',
              children: [
                _buildSwitchSetting(
                  icon: Icons.monitor,
                  title: 'Anonim Veri Paylaşımı',
                  value: _anonymousDataSharing,
                  onChanged: (val) => setState(() => _anonymousDataSharing = val),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSettingsSection(
              title: 'Bildirimler',
              children: [
                _buildSwitchSetting(
                  icon: Icons.person_add,
                  title: 'Arkadaşlık İsteği Bildirimleri',
                  value: _friendRequestNotifications,
                  onChanged: (val) => setState(() => _friendRequestNotifications = val),
                ),
                const Divider(color: Colors.grey, height: 1),
                _buildSwitchSetting(
                  icon: Icons.celebration,
                  title: 'Şehir Etkinliği Bildirimleri',
                  value: _cityEventNotifications,
                  onChanged: (val) => setState(() => _cityEventNotifications = val),
                ),
              ],
            ),
            const SizedBox(height: 40),
            _buildSaveButton(context),
          ],
        ),
      ),
    );
  }

  // --- Yardımcı Widget Fonksiyonları ---

  Widget _buildSettingsSection({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [customShadow],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSwitchSetting({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: buildIconContainer(icon),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: primaryColor,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
    );
  }

  Widget _buildNavigationSetting({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: buildIconContainer(icon),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
    );
  }

  Future<String?> _showVisibilityDialog(BuildContext context) async {
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Profil Görünürlüğü'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: ['Herkes', 'Arkadaşlar', 'Gizli'].map((option) {
              return ListTile(
                title: Text(option),
                leading: Radio<String>(
                  value: option,
                  // ignore: deprecated_member_use
                  groupValue: _profileVisibility,
                  // ignore: deprecated_member_use
                  onChanged: (String? value) {
                    if (value != null) Navigator.of(context).pop(value);
                  },
                ),
                onTap: () => Navigator.of(context).pop(option),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ayarlar kaydedildi!')));
          Navigator.of(context).pop();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'Değişiklikleri Kaydet',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
    );
  }
}