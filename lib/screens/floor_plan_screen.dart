import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import '../widgets/isometric_floor_plan_view.dart';
import 'route_plan_screen.dart';

class FloorPlanScreen extends StatefulWidget {
  final Function(AdliyeUnit unit)? onSelectUnit;

  const FloorPlanScreen({super.key, this.onSelectUnit});

  @override
  State<FloorPlanScreen> createState() => _FloorPlanScreenState();
}

class _FloorPlanScreenState extends State<FloorPlanScreen> {
  String selectedBlock = 'A BLOK';
  String selectedFloorLabel = '2. Kat';
  int selectedFloorNumber = 2;
  String searchQuery = '';

  final TextEditingController _searchCtrl = TextEditingController();

  List<AdliyeUnit> get unitsOnThisFloor {
    return MockData.allUnits.where((u) {
      final matchesFloor = u.floor == selectedFloorNumber;
      final matchesBlock = u.block == selectedBlock;
      if (searchQuery.isNotEmpty) {
        return matchesFloor &&
            (u.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                u.roomNumber.toLowerCase().contains(searchQuery.toLowerCase()));
      }
      return matchesFloor && matchesBlock;
    }).toList();
  }

  void _updateFloor(int index) {
    setState(() {
      selectedFloorLabel = MockData.floors[index];
      selectedFloorNumber = index; // 0: Zemin, 1: 1. Kat, etc.
    });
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
          'KAT PLANLARI',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: 0.8,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Selectors Card (Blok Seçimi & Kat Seçimi)
          Container(
            color: const Color(0xFF0F1E36),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Blok Seçimi',
                  style: TextStyle(color: Colors.white70, fontSize: 11.5, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 34,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.blocks.length,
                    itemBuilder: (context, idx) {
                      final block = MockData.blocks[idx];
                      final isSelected = block == selectedBlock;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(block),
                          selected: isSelected,
                          showCheckmark: false,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF1E293B),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          selectedColor: const Color(0xFF1976D2),
                          backgroundColor: const Color(0xFFF1F5F9),
                          elevation: isSelected ? 2 : 0,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(
                              color: isSelected ? const Color(0xFF1976D2) : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          onSelected: (val) {
                            if (val) setState(() => selectedBlock = block);
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Kat Seçimi',
                  style: TextStyle(color: Colors.white70, fontSize: 11.5, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 34,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.floors.length,
                    itemBuilder: (context, idx) {
                      final floorStr = MockData.floors[idx];
                      final isSelected = idx == selectedFloorNumber;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(floorStr),
                          selected: isSelected,
                          showCheckmark: false,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF1E293B),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          selectedColor: const Color(0xFFD32F2F),
                          backgroundColor: const Color(0xFFF1F5F9),
                          elevation: isSelected ? 2 : 0,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(
                              color: isSelected ? const Color(0xFFD32F2F) : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          onSelected: (val) {
                            if (val) _updateFloor(idx);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Visual Floor Plan Interactive Canvas
          Expanded(
            flex: 6,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Stack(
                children: [
                  IsometricFloorPlanView(
                    block: selectedBlock,
                    floor: selectedFloorNumber,
                    destinationName: '2. Ağır Ceza Mahkemesi',
                    showLiveRoute: true,
                    activeStep: 2,
                  ),

                  // Floating Map Action Buttons (Layers, Elevator, Zoom)
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Column(
                      children: [
                        _MapControlButton(
                          icon: Icons.layers,
                          tooltip: 'Katmanlar',
                          onTap: () {},
                        ),
                        const SizedBox(height: 8),
                        _MapControlButton(
                          icon: Icons.elevator,
                          tooltip: 'Asansör ve Merdivenler',
                          onTap: () {},
                        ),
                        const SizedBox(height: 8),
                        _MapControlButton(
                          icon: Icons.filter_list,
                          tooltip: 'Filtrele',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),

                  // Zoom in/out buttons
                  Positioned(
                    left: 12,
                    bottom: 24,
                    child: Column(
                      children: [
                        _MapControlButton(
                          icon: Icons.add,
                          tooltip: 'Yakınlaştır',
                          onTap: () {},
                        ),
                        const SizedBox(height: 6),
                        _MapControlButton(
                          icon: Icons.remove,
                          tooltip: 'Uzaklaştır',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Sheet: Units on this floor (Matching Page 3)
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                children: [
                  // Drag handle & title row
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 4),
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'BU KATTAKİ BİRİMLER',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                            Text(
                              '(${unitsOnThisFloor.length} Birim bulundu)',
                              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                        // Quick Search inside floor
                        Container(
                          width: 150,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: TextField(
                            controller: _searchCtrl,
                            onChanged: (v) => setState(() => searchQuery = v),
                            style: const TextStyle(fontSize: 12),
                            decoration: InputDecoration(
                              hintText: 'Kat İçinde Ara...',
                              hintStyle: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                              prefixIcon: const Icon(Icons.search, size: 16),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),

                  // List of units
                  Expanded(
                    child: unitsOnThisFloor.isEmpty
                        ? Center(
                            child: Text(
                              'Bu kat ve blokta aranan birim bulunamadı.',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            itemCount: unitsOnThisFloor.length,
                            separatorBuilder: (_, __) => const Divider(height: 1),
                            itemBuilder: (ctx, index) {
                              final item = unitsOnThisFloor[index];
                              return ListTile(
                                dense: true,
                                title: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                                subtitle: Text(
                                  'Kapı No: ${item.roomNumber} • ${item.description}',
                                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.navigation, color: Color(0xFF1565C0)),
                                  onPressed: () {
                                    if (widget.onSelectUnit != null) {
                                      widget.onSelectUnit!(item);
                                    } else {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => RoutePlanScreen(selectedUnit: item),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                  ),

                  // Cihaz İçi Çevrimdışı Veritabanı Bilgisi
                  Container(
                    width: double.infinity,
                    color: Colors.grey.shade50,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    alignment: Alignment.center,
                    child: Text(
                      'Cihaz İçi Çevrimdışı Veritabanı • İnternetsiz Çalışır',
                      style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.w600),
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
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _MapControlButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: const Color(0xFF37474F), size: 18),
        ),
      ),
    );
  }
}
