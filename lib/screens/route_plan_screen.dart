import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import '../widgets/isometric_floor_plan_view.dart';
import 'live_navigation_screen.dart';

class RoutePlanScreen extends StatefulWidget {
  final AdliyeUnit? selectedUnit;

  const RoutePlanScreen({super.key, this.selectedUnit});

  @override
  State<RoutePlanScreen> createState() => _RoutePlanScreenState();
}

class _RoutePlanScreenState extends State<RoutePlanScreen> {
  late AdliyeUnit targetUnit;
  String startPoint = 'Giriş Kapısı (Başlangıç)';

  final List<String> quickFilterChips = [
    'Savcılık',
    'İcra Dairesi',
    'Vezneler',
    'Kafeterya',
    'Asansörler',
  ];

  @override
  void initState() {
    super.initState();
    targetUnit = widget.selectedUnit ??
        MockData.allUnits.firstWhere(
          (u) => u.id == 'm3',
          orElse: () => MockData.allUnits.first,
        );
  }

  void _showUnitPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: 420,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hedef Birim Seçin',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: MockData.allUnits.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (ctx, index) {
                    final item = MockData.allUnits[index];
                    return ListTile(
                      dense: true,
                      leading: const Icon(Icons.place, color: Color(0xFFE53935)),
                      title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${item.block} - ${item.floorLabel}'),
                      onTap: () {
                        setState(() {
                          targetUnit = item;
                        });
                        Navigator.pop(ctx);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1E36),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1E36),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'ROTA OLUŞTUR',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: 0.8,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Origin & Destination Card (Matching Page 2 Mockup)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    const Icon(Icons.circle, color: Color(0xFF2E7D32), size: 14),
                    Container(
                      width: 2,
                      height: 24,
                      color: Colors.grey.shade400,
                    ),
                    const Icon(Icons.location_on, color: Color(0xFFD32F2F), size: 18),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        startPoint,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                          color: Color(0xFF263238),
                        ),
                      ),
                      const Divider(height: 16),
                      InkWell(
                        onTap: _showUnitPicker,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${targetUnit.name} (${targetUnit.floorLabel})',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: Color(0xFF0D47A1),
                                ),
                              ),
                            ),
                            const Icon(Icons.swap_vert, color: Colors.grey, size: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Horizontal Filter Chips
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: quickFilterChips.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    backgroundColor: Colors.white.withOpacity(0.12),
                    side: BorderSide(color: Colors.white.withOpacity(0.2)),
                    label: Text(
                      quickFilterChips[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onPressed: () {
                      final found = MockData.allUnits.firstWhere(
                        (u) => u.category.toLowerCase().contains(quickFilterChips[index].toLowerCase()) ||
                            u.name.toLowerCase().contains(quickFilterChips[index].toLowerCase()),
                        orElse: () => targetUnit,
                      );
                      setState(() {
                        targetUnit = found;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          // 3D Isometric Route Floor Plan Display
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: IsometricFloorPlanView(
                  block: targetUnit.block,
                  floor: targetUnit.floor,
                  destinationName: targetUnit.name,
                  showLiveRoute: true,
                  activeStep: 1,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Bottom Navigation Summary Card
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Duration & Distance
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '4 Dk',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Tahmini Varış Süresi',
                      style: TextStyle(fontSize: 10.5, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '180 m',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1976D2),
                      ),
                    ),
                    Text(
                      'Mesafe',
                      style: TextStyle(fontSize: 10.5, color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const SizedBox(width: 18),

                // Direction summary & Start Live Nav Button
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Asansörle ${targetUnit.floorLabel}\'a çıkın, sağa dönün.',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF334155),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (ctx) => LiveNavigationScreen(targetUnit: targetUnit),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE53935),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: const Text(
                          'Navigasyonu Başlat',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
