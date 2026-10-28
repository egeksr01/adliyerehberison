import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import '../widgets/kartal_adliyesi_complex_map_view.dart';
import 'route_plan_screen.dart';

class TransportEntrancesScreen extends StatefulWidget {
  final Function(AdliyeUnit unit)? onSelectUnit;

  const TransportEntrancesScreen({super.key, this.onSelectUnit});

  @override
  State<TransportEntrancesScreen> createState() => _TransportEntrancesScreenState();
}

class _TransportEntrancesScreenState extends State<TransportEntrancesScreen> {
  String selectedGate = 'A Kapısı (Ceza Mahkemeleri)';
  String currentBlockFocus = 'A BLOK';

  final List<Map<String, dynamic>> gates = [
    {
      'name': 'A Kapısı (Ceza Mahkemeleri)',
      'statusColor': const Color(0xFF2E7D32),
      'waitText': 'Bekleme Süresi: Az (~2 dk)',
      'block': 'A BLOK',
    },
    {
      'name': 'B Kapısı (Hukuk Mahkemeleri)',
      'statusColor': const Color(0xFFFFA000),
      'waitText': 'Bekleme Süresi: Orta (~10 dk)',
      'block': 'B BLOK',
    },
    {
      'name': 'C Kapısı (Savcılık / İdari)',
      'statusColor': const Color(0xFF2E7D32),
      'waitText': 'Bekleme Süresi: Az (~1 dk)',
      'block': 'C BLOK',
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
          'ULAŞIM & GİRİŞLER',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // 1. Ulaşım Noktaları Kartı
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ULAŞIM NOKTALARI',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F1E36),
                  ),
                ),
                const SizedBox(height: 10),
                _buildTransportRow(
                  icon: Icons.subway,
                  iconColor: const Color(0xFFD32F2F),
                  title: 'M4 Metro (Hastane-Adliye)',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.directions_walk, size: 14, color: Color(0xFF1976D2)),
                      const SizedBox(width: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Yaya 3 Dk',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Color(0xFF1976D2)),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 14),
                _buildTransportRow(
                  icon: Icons.directions_bus,
                  iconColor: const Color(0xFF1976D2),
                  title: 'İETT Otobüs Durağı',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.directions_walk, size: 14, color: Color(0xFF1976D2)),
                      const SizedBox(width: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Yaya 1 Dk',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Color(0xFF1976D2)),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 14),
                _buildTransportRow(
                  icon: Icons.local_parking,
                  iconColor: const Color(0xFF0288D1),
                  title: 'İSPARK ve Açık Otopark',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, size: 12, color: Color(0xFF2E7D32)),
                        SizedBox(width: 3),
                        Text(
                          'Müsait',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. Başlık: İstanbul Anadolu Adalet Sarayı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Row(
              children: [
                const Text(
                  'İstanbul Anadolu Adalet Sarayı',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F1E36),
                  ),
                ),
                const Spacer(),
                Text(
                  currentBlockFocus,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2),
                  ),
                ),
              ],
            ),
          ),

          // 3. YERleşke Haritası (Girişler ve Bloklar)
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: KartalAdliyesiComplexMapView(
                  selectedBlock: currentBlockFocus,
                  onBlockTap: (block) {
                    setState(() {
                      currentBlockFocus = block;
                      if (block == 'A BLOK') selectedGate = 'A Kapısı (Ceza Mahkemeleri)';
                      if (block == 'B BLOK') selectedGate = 'B Kapısı (Hukuk Mahkemeleri)';
                      if (block == 'C BLOK') selectedGate = 'C Kapısı (Savcılık / İdari)';
                    });
                  },
                  showRoute: true,
                ),
              ),
            ),
          ),

          // 4. Aktif Giriş Kapıları ve Durumu
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.door_sliding, size: 16, color: Color(0xFF0F1E36)),
                          SizedBox(width: 6),
                          Text(
                            'AKTİF GİRİŞ KAPILARI & DURUMU',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F1E36),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        currentBlockFocus,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFF1976D2)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  Expanded(
                    child: ListView.separated(
                      itemCount: gates.length,
                      separatorBuilder: (_, __) => const Divider(height: 6),
                      itemBuilder: (ctx, idx) {
                        final gate = gates[idx];
                        final isSelected = gate['name'] == selectedGate;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedGate = gate['name'];
                              currentBlockFocus = gate['block'];
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFE3F2FD) : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected ? const Color(0xFF1976D2) : Colors.transparent,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.square, size: 12, color: gate['statusColor']),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        gate['name'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5,
                                          color: isSelected ? const Color(0xFF0D47A1) : Colors.black87,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.access_time, size: 11, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Text(
                                            gate['waitText'],
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(Icons.check_circle, color: Color(0xFF1976D2), size: 18),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // "Bu Kapıdan İç Mekan Rotası Başlat" Butonu
                  ElevatedButton(
                    onPressed: () {
                      final sampleTarget = MockData.allUnits.firstWhere(
                        (u) => u.block == currentBlockFocus,
                        orElse: () => MockData.allUnits.first,
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RoutePlanScreen(selectedUnit: sampleTarget),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE53935),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Bu Kapıdan İç Mekan Rotası Başlat',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Footer: Metro ve otopark entegrasyonu
                  Center(
                    child: Text(
                      'Altyapı: CUE, Navigine ve Waymap Indoor Engine\nİstanbul Anadolu Adalet Sarayı © 2026',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransportRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget trailing,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
          ),
        ),
        trailing,
      ],
    );
  }
}
