import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import 'route_plan_screen.dart';

class SettingsFavoritesScreen extends StatefulWidget {
  final Function(AdliyeUnit unit)? onSelectUnit;

  const SettingsFavoritesScreen({super.key, this.onSelectUnit});

  @override
  State<SettingsFavoritesScreen> createState() => _SettingsFavoritesScreenState();
}

class _SettingsFavoritesScreenState extends State<SettingsFavoritesScreen> {
  bool isAccessibleRoute = true;
  bool isVoiceGuidance = true;

  final List<String> recentSearches = [
    'İcra Müdürlüğü (B Blok)',
    '1. Sulh Ceza Hakimliği',
  ];

  final List<AdliyeUnit> favoriteUnits = [
    MockData.allUnits.firstWhere((u) => u.id == 'm3_agir'),
    MockData.allUnits.firstWhere((u) => u.id == 'v1'),
  ];

  void _navigateToUnit(AdliyeUnit unit) {
    if (widget.onSelectUnit != null) {
      widget.onSelectUnit!(unit);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RoutePlanScreen(selectedUnit: unit),
        ),
      );
    }
  }

  void _showErrorReportDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'HATA BİLDİR / MAP DESTEK',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F1E36),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Haritada bir hata veya değişiklik mi fark ettiniz?',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              'Waymap/CUE haritalarındaki hataları, kapalı yolları veya yanlış oda numaralarını bize iletin.',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Hata bildiriminiz alındı. Teşekkürler!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text(
                  'Sorun / Hata Bildir',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Yerel Destek Servisi • Waymap / CUE Engine',
              style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1E36),
        centerTitle: true,
        title: const Text(
          'SIK KULLANILANLAR & AYARLAR',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        children: [
          // 1. SIK KULLANILANLAR (Favoriler)
          _buildSectionHeader(Icons.star, 'SIK KULLANILANLAR (Favoriler)'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: favoriteUnits.map((unit) {
                return ListTile(
                  leading: const Icon(Icons.star, color: Color(0xFFFFA000)),
                  title: Text(
                    unit.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                  ),
                  subtitle: Text(
                    '(${unit.block}, ${unit.floorLabel})',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1565C0).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.turn_right, color: Color(0xFF1565C0), size: 20),
                  ),
                  onTap: () => _navigateToUnit(unit),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          // 2. GEÇMİŞ ARAMALAR
          _buildSectionHeader(Icons.history, 'GEÇMİŞ ARAMALAR'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: recentSearches.map((search) {
                return ListTile(
                  leading: const Icon(Icons.access_time, color: Colors.blueGrey, size: 20),
                  title: Text(search, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  trailing: IconButton(
                    icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                    onPressed: () {
                      setState(() {
                        recentSearches.remove(search);
                      });
                    },
                  ),
                  onTap: () {
                    final matched = MockData.allUnits.firstWhere(
                      (u) => u.name.toLowerCase().contains(search.toLowerCase()) ||
                          u.category.toLowerCase().contains(search.toLowerCase()),
                      orElse: () => MockData.allUnits.first,
                    );
                    _navigateToUnit(matched);
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          // 3. AYARLAR VE ERİŞİLEBİLİRLİK
          _buildSectionHeader(Icons.settings, 'AYARLAR VE ERİŞİLEBİLİRLİK'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                // Erişilebilir Rota Toggle
                SwitchListTile(
                  value: isAccessibleRoute,
                  activeColor: const Color(0xFF2E7D32),
                  title: const Row(
                    children: [
                      Text(
                        'Erişilebilir Rota\n(Asansör & Rampa)',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.accessible, color: Color(0xFF1976D2), size: 20),
                    ],
                  ),
                  subtitle: const Text(
                    'Merdiven yerine asansörlü rotaları tercih eder.',
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  onChanged: (val) {
                    setState(() => isAccessibleRoute = val);
                  },
                ),
                const Divider(height: 1),

                // Sesli Yönlendirme Toggle
                SwitchListTile(
                  value: isVoiceGuidance,
                  activeColor: const Color(0xFF2E7D32),
                  title: const Text(
                    'Sesli Yönlendirme (Navigasyon)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  subtitle: const Text(
                    'Dönüşlerde ve kat değişimlerinde sesli bildirim verir.',
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  onChanged: (val) {
                    setState(() => isVoiceGuidance = val);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 4. CİHAZ İÇİ VERİ DURUMU
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1976D2).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.storage, color: Color(0xFF1976D2), size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Cihaz İçi Veri Durumu',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                          color: Color(0xFF0F1E36),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tüm Kat ve Birimler Cihazda Yüklü • Çevrimdışı Aktif',
                        style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 22),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 5. CİHAZ İÇİ VERİTABANI & ALTYAPI
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                const Icon(Icons.offline_pin, color: Color(0xFF2E7D32), size: 22),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cihaz İçi Veritabanı & Altyapı',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: Color(0xFF0F1E36),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'İnternet bağlantısı gerektirmez. Tüm Kartal Adliyesi kat planları ve birimleri telefonunuza gömülüdür.',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Yerel Bellek: %100 Çevrimdışı',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 6. ÇEVRİMDIŞI HARİTA PAKETİ DURUMU
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF81C784)),
            ),
            child: Row(
              children: [
                const Icon(Icons.map, color: Color(0xFF2E7D32), size: 22),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Çevrimdışı Harita Paketi Yüklendi',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Kartal Adliyesi tüm kat ve birim verileri cihazınızda yerel olarak saklanmaktadır. İnternet bağlantısı gerektirmez.',
                        style: TextStyle(fontSize: 11, color: Color(0xFF2E7D32)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 7. HATA BİLDİR / MAP DESTEK
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                const Text(
                  'HATA BİLDİR / MAP DESTEK',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: Color(0xFF0F1E36),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Haritada bir hata veya değişiklik mi fark ettiniz?',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 4),
                Text(
                  'Waymap/CUE haritalarındaki hataları, kapalı yolları veya yanlış oda numaralarını bize iletin.',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _showErrorReportDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE53935),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      'Sorun / Hata Bildir',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Yerel Destek Servisi • Waymap / CUE Engine',
                  style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Alt Telif ve Entegrasyon Künyesi
          Center(
            child: Text(
              'Altyapı: CUE, Navigine ve Waymap Indoor Engine\nİstanbul Anadolu Adalet Sarayı © 2026',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF0F1E36)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F1E36),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
