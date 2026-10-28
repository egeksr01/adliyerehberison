import 'package:flutter/material.dart';

class NotificationsSupportScreen extends StatefulWidget {
  const NotificationsSupportScreen({super.key});

  @override
  State<NotificationsSupportScreen> createState() => _NotificationsSupportScreenState();
}

class _NotificationsSupportScreenState extends State<NotificationsSupportScreen> {
  final List<Map<String, dynamic>> announcements = [
    {
      'type': 'important',
      'icon': Icons.error,
      'iconColor': Color(0xFFD32F2F),
      'title': 'ÖNEMLİ: C Blok 2. kat asansörü geçici olarak servis dışıdır.',
      'detail': 'Alternatif engelli rotaları için navigasyonu güncelleyin.',
    },
    {
      'type': 'info',
      'icon': Icons.offline_pin,
      'iconColor': Color(0xFF1976D2),
      'title': 'Duruşma Saatleri & Yoğunluk:',
      'detail': 'Blok girişlerinde yoğunluk yaşanmaktadır, lütfen kapı yönlendirmelerini takip ediniz.',
    },
  ];

  final List<Map<String, String>> faqs = [
    {
      'q': 'Navigasyon konumumu yanlış gösteriyorsa ne yapmalıyım?',
      'a': 'Telefonunuzun Bluetooth ve Konum servislerinin açık olduğundan emin olun. Giriş kapısındaki veya koridordaki en yakın QR kodunu okutarak konumunuzu hemen sıfırlayabilirsiniz.',
    },
    {
      'q': 'Farklı bir kattaki birime nasıl ulaşabilirim?',
      'a': 'Uygulama sizi bulunduğunuz kata en yakın asansör veya yürüyen merdivene yönlendirecektir. Kat değiştirdiğinizde bina içi sensörler yeni katınızı otomatik tanır.',
    },
    {
      'q': 'Engelli ve tekerlekli sandalye dostu rotayı nasıl açarım?',
      'a': 'Ayarlar sayfasından "Erişilebilir Rota" seçeneğini aktif ettiğinizde merdivenler tamamen devre dışı kalıp sadece asansör ve rampalar kullanılır.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1E36),
        centerTitle: true,
        title: const Text(
          'BİLDİRİMLER & DESTEK',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        children: [
          // 1. GÜNCEL BİLDİRİMLER & DUYURULAR (Matching Sayfa 8)
          const Text(
            'GÜNCEL BİLDİRİMLER & DUYURULAR',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F1E36),
            ),
          ),
          const SizedBox(height: 8),

          ...announcements.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(item['icon'], color: item['iconColor'], size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.5,
                            color: item['type'] == 'important' ? const Color(0xFFC62828) : const Color(0xFF0F1E36),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item['detail'],
                          style: TextStyle(fontSize: 11.5, color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 12),

          // 2. SIKÇA SORULAN SORULAR
          const Text(
            'SIKÇA SORULAN SORULAR',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F1E36),
            ),
          ),
          const SizedBox(height: 8),
          ...faqs.map((faq) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: ExpansionTile(
                iconColor: const Color(0xFF1976D2),
                title: Text(
                  faq['q']!,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Text(
                      faq['a']!,
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade700, height: 1.4),
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 20),
          Center(
            child: Text(
              'Cihaz İçi Çevrimdışı Bellek • Sürüm v1.4.2\nKartal Adliyesi Bilgi İşlem Müdürlüğü',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10.5, color: Colors.grey.shade500),
            ),
          ),
        ],
      ),
    );
  }
}
