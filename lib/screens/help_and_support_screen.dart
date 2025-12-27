// lib/screens/help_and_support_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 24),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Yardım ve Destek', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildFAQSection(),
                  _buildContactSection(context),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Yardımcı Widget Fonksiyonları ---

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: primaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Icon(Icons.search, color: Colors.grey.shade600),
            ),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Nasıl yardımcı olabiliriz?',
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
                ),
                style: const TextStyle(color: Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQSection() {
    final List<Map<String, String>> faqData = [
      {'title': 'Hesabım ve Profilim', 'content': 'Hesap ayarlarınıza erişmek, profil bilgilerinizi güncellemek veya şifrenizi değiştirmek için \'Profil\' sekmesine gidin. Güvenliğiniz için güçlü bir şifre kullanmanızı öneririz.', 'open': 'false'},
      {'title': 'ETICOIN (ETI)', 'content': 'ETICOIN (ETI), veri etiketleme görevlerini tamamlayarak kazandığınız uygulama içi para birimidir. Bu paraları şehir haritanızda yeni binalar satın almak ve mevcut binalarınızı özelleştirmek için kullanabilirsiniz.', 'open': 'true'},
      {'title': 'Veri Etiketleme', 'content': 'Ana ekrandaki \'Görevler\' bölümünden yeni veri etiketleme görevleri alabilirsiniz. Her görevin kendine özgü talimatları vardır, lütfen başlamadan önce dikkatlice okuyun.', 'open': 'false'},
      {'title': 'Şehir Haritası ve Binalar', 'content': 'Kazandığınız ETI\'ler ile \'Mağaza\' bölümünden yeni binalar satın alabilir ve şehrinizi güzelleştirebilirsiniz. Binalarınıza tıklayarak onları farklı renk ve stillerle özelleştirebilirsiniz.', 'open': 'false'},
      {'title': 'Teknik Sorunlar', 'content': 'Uygulama çökerse veya bağlantı hatası alırsanız, öncelikle internet bağlantınızı kontrol edip uygulamayı yeniden başlatmayı deneyin. Sorun devam ederse lütfen destek ekibimizle iletişime geçin.', 'open': 'false'},
    ];

    return Column(
      children: faqData.map((faq) => Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: _buildFAQTile(
          title: faq['title']!,
          content: faq['content']!,
          isInitiallyExpanded: faq['open'] == 'true',
        ),
      )).toList(),
    );
  }

  Widget _buildFAQTile({
    required String title,
    required String content,
    required bool isInitiallyExpanded,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ExpansionTile(
        initiallyExpanded: isInitiallyExpanded,
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
        trailing: Icon(Icons.expand_more, color: Colors.black87),
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0, top: 4.0),
            child: Text(content, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    // ignore: deprecated_member_use
    var withOpacity = primaryColor.withOpacity(0.1);
    return Padding(
      padding: const EdgeInsets.only(top: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: withOpacity,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Aradığını Bulamadın mı?', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 8),
            Text('Destek ekibimizle iletişime geçin.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Destek Talebi Oluşturuluyor...'))),
                icon: const Icon(Icons.mail, color: Colors.black),
                label: const Text('Destek Talebi Oluştur', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}