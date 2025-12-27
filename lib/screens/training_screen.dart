// lib/screens/training_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, size: 30),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Detaylı Eğitim', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 16, bottom: 120, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBasicTrainingSection(),
                const SizedBox(height: 24),
                _buildAdvancedTechniquesSection(context),
                const SizedBox(height: 24),
                _buildFAQSection(),
              ],
            ),
          ),
          _buildFooter(context), // Alt Kısımdaki Sabit Buton
        ],
      ),
    );
  }

  // --- Yardımcı Widget Fonksiyonları ---

  Widget _buildBasicTrainingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Temel Eğitim: Sınırlayıcı Kutular', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('İlk görevin için temel bilgileri öğren. Aşağıdaki videoyu izle ve adımları takip et.', style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
        const SizedBox(height: 12),
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.black,
              image: const DecorationImage(
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBP4UKPaRuJEgSrvNX5vTDm_WOi7DxET4mL7aEvrFqYPYe3Jhfw6G6811fV4pc1-1YznTWWF9NSIM6M9HlVSDHBleK9BFzoQ9eqN_T2527xZh9U8UqZ-9Apm9ncliHFL73fVFL3Suxh5e_ASan8AHNfaHpTUlwp97F89i0_j0PNaf0R0ItwPS0WPEjAGCxk9I6TON2W_ZldKvrahi7OY8eFA1WW_sZk5083AkCEnpCO3u10g534jlfWO4cb1uOyW7Ol6IAX6egwrks'), 
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                width: 64, height: 64,
                // ignore: deprecated_member_use
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.3)),
                child: const Icon(Icons.play_arrow, size: 48, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancedTechniquesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Gelişmiş Teknikler', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _buildListTileWithIcon(
          icon: Icons.fullscreen,
          title: 'Kısmen Görünen Nesneler',
          subtitle: 'Görüntü kenarlarıyla kesişen nesneleri etiketleme.',
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Detay sayfasına gidilecek'))),
        ),
        const SizedBox(height: 8),
        _buildListTileWithIcon(
          icon: Icons.layers,
          title: 'Üst Üste Binen Nesneler',
          subtitle: 'Birbirini örten birden fazla nesneyi etiketleme.',
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Detay sayfasına gidilecek'))),
        ),
      ],
    );
  }

  Widget _buildListTileWithIcon({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 48, height: 48,
          // ignore: deprecated_member_use
          decoration: BoxDecoration(color: primaryColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, size: 28, color: primaryColor),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
      ),
    );
  }

  Widget _buildFAQSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sıkça Karşılaşılan Zorluklar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _buildFAQTile(
          title: 'Gölgeleri etiketlemeli miyim?',
          content: 'Hayır, etiketleme sadece nesnenin kendisini kapsamalıdır. Gölgeler, etiketlemenin dışında tutulmalıdır.',
          isInitiallyExpanded: false,
        ),
        const SizedBox(height: 8),
        _buildFAQTile(
          title: 'Kutu ne kadar sıkı olmalı?',
          isInitiallyExpanded: true,
          contentWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Etiketlediğiniz nesnenin etrafında mümkün olduğunca az boşluk bırakın. Ancak nesnenin hiçbir parçasını dışarıda bırakmadığınızdan emin olun. İşte bir örnek:', style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
              const SizedBox(height: 12),
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBvQQVCuuIXXw8n4_01Sv_U8KblG5JQLsZ-nFM39oa6fUHjuOAJ-EoyLvffoTNcYY3EbxPAVM5lrkiWXA03LElZux7GAZDUqPDZNMiNCMg8QcZdGQxJcOttVjO0J7hY7qRZvccbztTU91vjuCDXnnNyjDch81_Tm4aUUR6ps9CaiMYbihd_Y4b8T2xSev9bf-Sej7NA3zS5A3UQ19dwTJ_mwCbe28DPver8A7qf67NL7h_5SseFUgA9oDNixB1W2IQksIer7-qw_QI', 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(height: 150, color: Colors.grey.shade300, child: const Center(child: Text('Örnek Resim'))),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFAQTile({
    required String title,
    String? content,
    Widget? contentWidget,
    required bool isInitiallyExpanded,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ExpansionTile(
        initiallyExpanded: isInitiallyExpanded,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        trailing: Icon(Icons.expand_more, color: primaryColor),
        childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        children: [
          contentWidget ?? Text(
            content ?? '',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.only(top: 8, bottom: 32, left: 16, right: 16),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: backgroundLight.withOpacity(0.9),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
              ),
              child: const Text('Görevi Anladım', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
            ),
          ),
        ),
      ),
    );
  }
}
