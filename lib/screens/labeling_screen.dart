import 'package:flutter/material.dart';
import '../constants.dart';

class LabelingScreen extends StatelessWidget {
  const LabelingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, size: 30),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('GÖREV: Sınırlayıcı Kutular', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                // Sol Bölüm: Talimatlar ve İpuçları
                _buildInstructionsPanel(context),

                // Sağ Bölüm: Etiketleme Alanı (Simülasyon)
                _buildLabelingArea(),
              ],
            ),
          ),
          // Alt Bölüm: Görevi Bitirme Düğmesi
          _buildCompletionButton(context),
        ],
      ),
    );
  }

  // --- Yardımcı Widget Fonksiyonları ---

  Widget _buildInstructionsPanel(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.35, // %35 Genişlik
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundLight,
        border: Border(right: BorderSide(color: Colors.grey.shade300, width: 1)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Etiketleme Talimatları', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: woodBrown)),
            const Divider(),
            _buildInstructionItem(Icons.crop_square, 'Nesne: Araba', 'Görüntüdeki her arabayı etiketle.'),
            _buildInstructionItem(Icons.zoom_in, 'Yakınlaştırma', 'Kutuyu nesneye olabildiğince yakın çiz.'),
            _buildInstructionItem(Icons.info_outline, 'Dikkat!', 'Gölgeleri ve kısmen görünen nesneleri etiketleme.'),
            const SizedBox(height: 20),
            Text('Kazanılacak ETI: 50', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionItem(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: primaryColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabelingArea() {
    return Expanded(
      child: Container(
        color: backgroundDark, // Etiketleme arka planı
        child: Center(
          child: AspectRatio(
            aspectRatio: 4 / 3, // Görüntü oranına uygun bir alan
            child: Stack(
              children: [
                // Görüntü Simülasyonu
                Image.network(
                  'https://picsum.photos/800/600?random=1', // Etiketlenecek görüntü
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade800,
                    child: const Center(child: Text("Görüntü Yüklenemedi", style: TextStyle(color: Colors.white))),
                  ),
                ),
                
                // Simülasyon Etiketleme Kutusu (Simülasyon amaçlı sabit bir kutu)
                Positioned(
                  left: 50,
                  top: 80,
                  width: 150,
                  height: 100,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: brightRed, width: 3),
                    ),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        color: brightRed,
                        child: const Text('Araba [Seçili]', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ),
                  ),
                ),

                // Gerçek uygulamada buraya Gesture Detector ve Custom Painter gelirdi.
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 5)],
      ),
      child: SafeArea(
        top: false,
        child: ElevatedButton.icon(
          onPressed: () {
            // Başarılı Görev Tamamlama Mesajı ve ETI Kazanımı
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('Görev Tamamlandı! +50 ETICOIN kazandınız.'),
              backgroundColor: primaryColor,
            ));
            Navigator.of(context).pop(); // Harita ekranına geri dön
          },
          icon: const Icon(Icons.task_alt, color: Colors.black),
          label: const Text('Gönder ve Bitir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
    );
  }
}