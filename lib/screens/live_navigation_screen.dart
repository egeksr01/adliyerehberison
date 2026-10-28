import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/adliye_unit.dart';
import '../widgets/isometric_floor_plan_view.dart';

class LiveNavigationScreen extends StatefulWidget {
  final AdliyeUnit targetUnit;

  const LiveNavigationScreen({
    super.key,
    required this.targetUnit,
  });

  @override
  State<LiveNavigationScreen> createState() => _LiveNavigationScreenState();
}

class _LiveNavigationScreenState extends State<LiveNavigationScreen> {
  int currentStepIndex = 1;
  late List<NavigationStep> steps;
  bool isVoiceEnabled = true;

  @override
  void initState() {
    super.initState();
    steps = MockData.getStepsTo(widget.targetUnit);
  }

  void _nextStep() {
    if (currentStepIndex < steps.length - 1) {
      setState(() {
        currentStepIndex++;
      });
    } else {
      _showArrivalDialog();
    }
  }

  void _previousStep() {
    if (currentStepIndex > 0) {
      setState(() {
        currentStepIndex--;
      });
    }
  }

  void _showArrivalDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 28),
            SizedBox(width: 8),
            Text('Hedefe Ulaştınız!'),
          ],
        ),
        content: Text(
          '${widget.targetUnit.name} (${widget.targetUnit.roomNumber}) önündesiniz.\nİyi çalışmalar / duruşmalar dileriz.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // back to previous
            },
            child: const Text('Navigasyonu Tamamla', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final step = steps[currentStepIndex];
    final remainingMeters = steps
        .sublist(currentStepIndex)
        .fold<int>(0, (sum, item) => sum + item.distanceMeters);
    final remainingMinutes = (remainingMeters / 45).ceil();

    return Scaffold(
      backgroundColor: const Color(0xFF0F1E36),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1E36),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'CANLI NAVİGASYON',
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
            icon: Icon(
              isVoiceEnabled ? Icons.volume_up : Icons.volume_off,
              color: isVoiceEnabled ? const Color(0xFF00E676) : Colors.white60,
            ),
            onPressed: () {
              setState(() {
                isVoiceEnabled = !isVoiceEnabled;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isVoiceEnabled ? 'Sesli yönlendirme açıldı' : 'Sesli yönlendirme kapatıldı'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Navigation Turn-by-Turn Header Card (Matching Page 5)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Direction Arrow Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getIconForStep(step.iconType),
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 14),
                // Text instruction
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.instruction,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F1E36),
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.subDetail,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Navigine / CUE Sensor Status Banner
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                const Icon(Icons.signal_cellular_alt, color: Color(0xFF00E676), size: 16),
                const SizedBox(width: 8),
                const Text(
                  'Navigine / CUE Sensörleri: Aktif (BLE Beacons & IMU)',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${widget.targetUnit.floorLabel} • ${widget.targetUnit.block}',
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // Live Floor Plan Display with moving avatar
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: IsometricFloorPlanView(
                  block: widget.targetUnit.block,
                  floor: widget.targetUnit.floor,
                  destinationName: widget.targetUnit.name,
                  showLiveRoute: true,
                  activeStep: currentStepIndex,
                ),
              ),
            ),
          ),

          // Live Navigation Bottom Panel (Matching Page 5)
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    // Remaining Time & Distance
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$remainingMinutes Dk',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        Text(
                          'Kalan Süre',
                          style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$remainingMeters m',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                        Text(
                          'Kalan Mesafe',
                          style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),

                    // Target unit name & End Navigation Button
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.flag, color: Color(0xFFE53935), size: 18),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Hedef: ${widget.targetUnit.name}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: Color(0xFF263238),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              if (currentStepIndex > 0)
                                IconButton(
                                  icon: const Icon(Icons.arrow_back_ios, size: 18),
                                  onPressed: _previousStep,
                                ),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (currentStepIndex < steps.length - 1) {
                                      _nextStep();
                                    } else {
                                      Navigator.pop(context);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: currentStepIndex < steps.length - 1
                                        ? const Color(0xFF1976D2)
                                        : const Color(0xFFE53935),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 13),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    currentStepIndex < steps.length - 1 ? 'Sonraki Adım' : 'Navigasyonu Bitir',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(height: 1),
                const SizedBox(height: 6),
                Text(
                  'Cihaz İçi Çevrimdışı Harita • %100 İnternetsiz Navigasyon',
                  style: TextStyle(fontSize: 10.5, color: Colors.grey.shade600, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForStep(String type) {
    switch (type) {
      case 'turn_right':
        return Icons.turn_right;
      case 'turn_left':
        return Icons.turn_left;
      case 'elevator':
        return Icons.elevator;
      case 'flag':
        return Icons.flag;
      default:
        return Icons.arrow_upward;
    }
  }
}
