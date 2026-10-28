import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import 'route_plan_screen.dart';

class DirectoryScreen extends StatefulWidget {
  final Function(AdliyeUnit unit)? onSelectUnit;

  const DirectoryScreen({super.key, this.onSelectUnit});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  String searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  // Active expanded panel states
  final Map<String, bool> _categoryExpansion = {
    'Mahkemeler': true,
    'Savcılık': false,
    'İcra Daireleri': false,
    'Sosyal Alanlar': false,
    'Vezneler & Ön Büro': false,
  };

  @override
  Widget build(BuildContext context) {
    final filteredUnits = MockData.allUnits.where((u) {
      if (searchQuery.isEmpty) return true;
      return u.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.category.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.roomNumber.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.block.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0F1E36),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1E36),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'REHBER & DİZİN',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: 0.8,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search input box (Matching Page 4 Mockup)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => searchQuery = v),
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                icon: const Icon(Icons.search, color: Colors.blueGrey),
                hintText: 'Birim, mahkeme veya hizmet arayın...',
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                border: InputBorder.none,
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => searchQuery = '');
                        },
                      )
                    : null,
              ),
            ),
          ),

          // Main Directory Content
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 8),
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: searchQuery.isNotEmpty
                  ? _buildSearchResults(filteredUnits)
                  : _buildAccordionCategories(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(List<AdliyeUnit> list) {
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'Aramanıza uygun birim bulunamadı.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (ctx, idx) {
        final item = list[idx];
        return ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF0D47A1).withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.location_on, color: Color(0xFF0D47A1)),
          ),
          title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
          subtitle: Text('${item.block} • ${item.floorLabel} (No: ${item.roomNumber})'),
          trailing: const Icon(Icons.north_east, color: Color(0xFF1976D2), size: 20),
          onTap: () => _goToRoute(item),
        );
      },
    );
  }

  Widget _buildAccordionCategories() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: MockData.categories.map((category) {
        final categoryUnits = MockData.allUnits.where((u) => u.category == category).toList();
        final isExpanded = _categoryExpansion[category] ?? false;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              initiallyExpanded: isExpanded,
              onExpansionChanged: (exp) {
                setState(() {
                  _categoryExpansion[category] = exp;
                });
              },
              iconColor: const Color(0xFF1976D2),
              collapsedIconColor: Colors.grey.shade600,
              tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              title: Text(
                category,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: Color(0xFF0F1E36),
                ),
              ),
              subtitle: Text(
                _getCategorySubtitle(category),
                style: TextStyle(
                  fontSize: 11.5,
                  color: Colors.grey.shade500,
                ),
              ),
              children: [
                const Divider(height: 1),
                ...categoryUnits.map((unit) {
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
                    title: Text(
                      unit.name,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF334155),
                      ),
                    ),
                    subtitle: Text(
                      '${unit.block} • ${unit.floorLabel} (Oda: ${unit.roomNumber})',
                      style: TextStyle(fontSize: 11.5, color: Colors.grey.shade500),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1976D2).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.north_east, color: Color(0xFF1976D2), size: 18),
                    ),
                    onTap: () => _goToRoute(unit),
                  );
                }),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  String _getCategorySubtitle(String cat) {
    switch (cat) {
      case 'Mahkemeler':
        return 'Asliye, Ağır Ceza, Sulh Hukuk salonları';
      case 'Savcılık':
        return 'Bürolar, ifade, müracaat, soruşturma';
      case 'İcra Daireleri':
        return 'İcra müdürlükleri, vezneler, satış odaları';
      case 'Sosyal Alanlar':
        return 'Kafeterya, WC, Mescit, Bankamatikler...';
      case 'Vezneler & Ön Büro':
        return 'Harç veznesi, evrak teslim, ön büro';
      default:
        return 'Bina içi servisler';
    }
  }

  void _goToRoute(AdliyeUnit unit) {
    if (widget.onSelectUnit != null) {
      widget.onSelectUnit!(unit);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (ctx) => RoutePlanScreen(selectedUnit: unit),
        ),
      );
    }
  }
}
