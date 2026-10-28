import 'package:flutter/material.dart';

class KartalAdliyesiComplexMapView extends StatefulWidget {
  final String? selectedBlock;
  final Function(String blockName)? onBlockTap;
  final bool showRoute;
  final String startGate;
  final String targetLocation;

  const KartalAdliyesiComplexMapView({
    super.key,
    this.selectedBlock,
    this.onBlockTap,
    this.showRoute = true,
    this.startGate = 'B Kapısı (Güney Giriş)',
    this.targetLocation = 'A Blok - 2. Kat (3. Ağır Ceza)',
  });

  @override
  State<KartalAdliyesiComplexMapView> createState() => _KartalAdliyesiComplexMapViewState();
}

class _KartalAdliyesiComplexMapViewState extends State<KartalAdliyesiComplexMapView> {
  late String _activeBlock;

  @override
  void initState() {
    super.initState();
    _activeBlock = widget.selectedBlock ?? 'A BLOK';
  }

  @override
  void didUpdateWidget(covariant KartalAdliyesiComplexMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedBlock != null && widget.selectedBlock != _activeBlock) {
      _activeBlock = widget.selectedBlock!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Custom Painter: Keskin Geometrik (Dikdörtgen & Kare) Kartal Yerleşkesi
            Positioned.fill(
              child: GestureDetector(
                onTapUp: (details) {
                  // Blok tıklama algılama
                  final size = context.size;
                  if (size == null) return;
                  final dy = details.localPosition.dy / size.height;
                  final dx = details.localPosition.dx / size.width;

                  String clicked = _activeBlock;
                  if (dy < 0.28 && dx > 0.35 && dx < 0.65) {
                    clicked = 'E BLOK';
                  } else if (dy >= 0.25 && dy < 0.45) {
                    clicked = 'A BLOK';
                  } else if (dy >= 0.45 && dy < 0.62) {
                    if (dx < 0.40) {
                      clicked = 'D BLOK';
                    } else if (dx >= 0.40 && dx <= 0.60) {
                      clicked = 'C BLOK';
                    } else {
                      clicked = 'H BLOK';
                    }
                  } else if (dy >= 0.62 && dy < 0.82) {
                    clicked = 'B BLOK';
                  } else if (dy >= 0.80 && dx < 0.35) {
                    clicked = 'G BLOK';
                  }

                  setState(() => _activeBlock = clicked);
                  if (widget.onBlockTap != null) widget.onBlockTap!(clicked);
                },
                child: CustomPaint(
                  painter: _GeometricAdliyePainter(
                    selectedBlock: _activeBlock,
                    showRoute: widget.showRoute,
                  ),
                ),
              ),
            ),

            // Üst Sol: Seçili Blok Göstergesi
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white24, width: 0.8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _getBlockColor(_activeBlock),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Seçili Alan: $_activeBlock',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Üst Sağ: M4 Metro Giriş Rozeti
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.subway, color: Color(0xFFD32F2F), size: 14),
                    SizedBox(width: 4),
                    Text(
                      'METRO GİRİŞİ',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F1E36),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Alt Bilgi Şeridi: Navigasyon & Otopark Durumu
            Positioned(
              left: 12,
              bottom: 10,
              right: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Vektörel Geometrik Blok Modeli',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00C853).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFF00C853), width: 0.8),
                    ),
                    child: const Text(
                      'P Açık/Kapalı Otopark Aktif',
                      style: TextStyle(color: Color(0xFF00E676), fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBlockColor(String block) {
    switch (block) {
      case 'A BLOK':
        return const Color(0xFF2563EB); // Mavi
      case 'B BLOK':
        return const Color(0xFFDC2626); // Kırmızı
      case 'C BLOK':
        return const Color(0xFFF59E0B); // Sarı/Turuncu
      case 'D BLOK':
        return const Color(0xFFEA580C); // Turuncu
      case 'E BLOK':
        return const Color(0xFF60A5FA); // Açık Mavi
      case 'G BLOK':
        return const Color(0xFF7E22CE); // Mor
      case 'H BLOK':
        return const Color(0xFF64748B); // Gri
      default:
        return const Color(0xFF2563EB);
    }
  }
}

class _GeometricAdliyePainter extends CustomPainter {
  final String selectedBlock;
  final bool showRoute;

  _GeometricAdliyePainter({
    required this.selectedBlock,
    required this.showRoute,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Arka plan ızgara (Grid) çizimi - Modern mimari teknik plan görünümü
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..strokeWidth = 1;
    for (double x = 0; x < w; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = 0; y < h; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    void drawGeometricRect({
      required Rect rect,
      required Color color,
      required String label,
      bool isSelected = false,
      String? subLabel,
    }) {
      final fillPaint = Paint()
        ..color = isSelected ? color : color.withOpacity(0.85)
        ..style = PaintingStyle.fill;

      final borderPaint = Paint()
        ..color = isSelected ? Colors.white : Colors.black.withOpacity(0.3)
        ..strokeWidth = isSelected ? 2.5 : 1.2
        ..style = PaintingStyle.stroke;

      // Keskin köşeli geometrik dikdörtgen/kare
      canvas.drawRect(rect, fillPaint);
      canvas.drawRect(rect, borderPaint);

      // Seçili ise vurgu ışıması
      if (isSelected) {
        final glowPaint = Paint()
          ..color = Colors.white.withOpacity(0.3)
          ..strokeWidth = 4
          ..style = PaintingStyle.stroke;
        canvas.drawRect(rect.inflate(3), glowPaint);
      }

      // Etiket
      final span = TextSpan(
        text: label,
        style: TextStyle(
          color: Colors.white,
          fontSize: isSelected ? 12.5 : 11.5,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.6,
          shadows: const [Shadow(color: Colors.black54, blurRadius: 4)],
        ),
      );
      final tp = TextPainter(text: span, textDirection: TextDirection.ltr)..layout();
      tp.paint(canvas, Offset(rect.center.dx - tp.width / 2, rect.center.dy - tp.height / 2 - (subLabel != null ? 6 : 0)));

      if (subLabel != null) {
        final subSpan = TextSpan(
          text: subLabel,
          style: const TextStyle(color: Colors.white70, fontSize: 8.5, fontWeight: FontWeight.w600),
        );
        final subTp = TextPainter(text: subSpan, textDirection: TextDirection.ltr)..layout();
        subTp.paint(canvas, Offset(rect.center.dx - subTp.width / 2, rect.center.dy + 4));
      }
    }

    // 1. E BLOK (Üst Merkez - Kare/Dikdörtgen Form)
    final eRect = Rect.fromLTWH(w * 0.40, h * 0.08, w * 0.20, h * 0.16);
    drawGeometricRect(
      rect: eRect,
      color: const Color(0xFF3B82F6),
      label: 'E BLOK',
      isSelected: selectedBlock == 'E BLOK',
    );

    // E Blok - A Blok Bağlantı Koridoru
    canvas.drawRect(
      Rect.fromLTWH(w * 0.47, h * 0.24, w * 0.06, h * 0.05),
      Paint()..color = const Color(0xFF60A5FA),
    );

    // 2. A BLOK (Üst Blok - Segmentli Keskin Dikdörtgen Modüler Şerit)
    // Yuvarlak kavis yerine 3 kademeli keskin dikdörtgenler
    final aLeft = Rect.fromLTWH(w * 0.10, h * 0.27, w * 0.24, h * 0.14);
    final aCenter = Rect.fromLTWH(w * 0.34, h * 0.29, w * 0.32, h * 0.14);
    final aRight = Rect.fromLTWH(w * 0.66, h * 0.27, w * 0.24, h * 0.14);

    final aColor = const Color(0xFF1D4ED8);
    drawGeometricRect(rect: aLeft, color: aColor, label: '', isSelected: selectedBlock == 'A BLOK');
    drawGeometricRect(rect: aRight, color: aColor, label: '', isSelected: selectedBlock == 'A BLOK');
    drawGeometricRect(
      rect: aCenter,
      color: aColor,
      label: 'A BLOK (Ceza)',
      isSelected: selectedBlock == 'A BLOK',
      subLabel: 'Mahkemeler, Duruşma Salonları',
    );

    // Kapalı Otopark Giriş Simgesi (Sol üst)
    _drawParkingBadge(canvas, Offset(w * 0.05, h * 0.22), 'P', 'Kapalı Otopark');

    // 3. ORTA KORİDOR VE BLOKLAR (D Blok, C Blok, H Blok)
    // D BLOK (Sol Merkez - Dikdörtgen Keskin Form)
    final dRect = Rect.fromLTWH(w * 0.12, h * 0.47, w * 0.26, h * 0.11);
    drawGeometricRect(
      rect: dRect,
      color: const Color(0xFFEA580C), // Turuncu
      label: 'D BLOK',
      isSelected: selectedBlock == 'D BLOK',
    );

    // C BLOK (Merkez Çekirdek - Kare / Atrium / Dikey Şaft)
    final cRect = Rect.fromLTWH(w * 0.41, h * 0.45, w * 0.18, h * 0.15);
    drawGeometricRect(
      rect: cRect,
      color: const Color(0xFFEAB308), // Sarı/Gold
      label: 'C BLOK',
      isSelected: selectedBlock == 'C BLOK',
      subLabel: 'Merkezi Atrium',
    );

    // C Blok içindeki Asansör & Merdiven Kulesi (Kare Izgara Deseni)
    final shaftPaint = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRect(Rect.fromLTWH(w * 0.46, h * 0.48, w * 0.08, h * 0.09), shaftPaint);

    // H BLOK (Sağ Merkez - Dikdörtgen Form)
    final hRect = Rect.fromLTWH(w * 0.62, h * 0.47, w * 0.26, h * 0.11);
    drawGeometricRect(
      rect: hRect,
      color: const Color(0xFF64748B), // Slate Gri
      label: 'H BLOK',
      isSelected: selectedBlock == 'H BLOK',
    );

    // D-C ve C-H Bağlantı Köprüleri (Dikdörtgen Geometrik Geçitler)
    final bridgePaint = Paint()..color = const Color(0xFF94A3B8);
    canvas.drawRect(Rect.fromLTWH(w * 0.38, h * 0.50, w * 0.03, h * 0.05), bridgePaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.59, h * 0.50, w * 0.03, h * 0.05), bridgePaint);

    // A ve B Bloklara Merkezden Dikey Bağlantı Şaftları
    canvas.drawRect(Rect.fromLTWH(w * 0.48, h * 0.43, w * 0.04, h * 0.02), bridgePaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.48, h * 0.60, w * 0.04, h * 0.04), bridgePaint);

    // 4. B BLOK (Alt Blok - Segmentli Keskin Dikdörtgen Şerit)
    final bLeft = Rect.fromLTWH(w * 0.10, h * 0.67, w * 0.24, h * 0.14);
    final bCenter = Rect.fromLTWH(w * 0.34, h * 0.65, w * 0.32, h * 0.14);
    final bRight = Rect.fromLTWH(w * 0.66, h * 0.67, w * 0.24, h * 0.14);

    final bColor = const Color(0xFFDC2626); // Kırmızı
    drawGeometricRect(rect: bLeft, color: bColor, label: '', isSelected: selectedBlock == 'B BLOK');
    drawGeometricRect(rect: bRight, color: bColor, label: '', isSelected: selectedBlock == 'B BLOK');
    drawGeometricRect(
      rect: bCenter,
      color: bColor,
      label: 'B BLOK (Hukuk)',
      isSelected: selectedBlock == 'B BLOK',
      subLabel: 'Hukuk Mahkemeleri, Kalemler',
    );

    // 5. G BLOK (Sol Alt - Keskin Dikdörtgen)
    final gRect = Rect.fromLTWH(w * 0.08, h * 0.83, w * 0.16, h * 0.12);
    drawGeometricRect(
      rect: gRect,
      color: const Color(0xFF7E22CE), // Mor
      label: 'G BLOK',
      isSelected: selectedBlock == 'G BLOK',
    );

    // Açık Otopark Simgesi (Alt Merkez)
    _drawParkingBadge(canvas, Offset(w * 0.50, h * 0.87), 'P', 'Açık Otopark');

    // 6. CANLI YÖNLENDİRME ROTASI (B Kapısından C Merkezi üzerinden A Blok'a)
    if (showRoute) {
      final routePaint = Paint()
        ..color = const Color(0xFF00E676)
        ..strokeWidth = 4.0
        ..strokeCap = StrokeCap.square
        ..strokeJoin = StrokeJoin.miter
        ..style = PaintingStyle.stroke;

      final routePath = Path();
      // Başlangıç: B Blok Güney Kapısı
      routePath.moveTo(w * 0.50, h * 0.79);
      // Düz C Blok Merkez Atrium'a
      routePath.lineTo(w * 0.50, h * 0.52);
      // C Blok'tan A Blok Kuzey'e
      routePath.lineTo(w * 0.50, h * 0.36);
      // A Blok içinde 3. Ağır Ceza salonuna
      routePath.lineTo(w * 0.62, h * 0.36);

      canvas.drawPath(routePath, routePaint);

      // Başlangıç Pin (Yeşil Kare)
      final startPaint = Paint()..color = const Color(0xFF00C853);
      canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.50, h * 0.79), width: 14, height: 14), startPaint);
      canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.50, h * 0.79), width: 6, height: 6),
        Paint()..color = Colors.white,
      );

      // Hedef Pin (Kırmızı Kare)
      final endPaint = Paint()..color = const Color(0xFFFF1744);
      canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.62, h * 0.36), width: 16, height: 16), endPaint);
      canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.62, h * 0.36), width: 6, height: 6),
        Paint()..color = Colors.white,
      );
    }
  }

  void _drawParkingBadge(Canvas canvas, Offset pos, String letter, String desc) {
    final bgPaint = Paint()..color = Colors.white;
    final r = Rect.fromCenter(center: pos, width: 22, height: 22);
    canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(4)), bgPaint);

    final pSpan = TextSpan(
      text: letter,
      style: const TextStyle(color: Color(0xFF0288D1), fontSize: 13, fontWeight: FontWeight.w900),
    );
    final pTp = TextPainter(text: pSpan, textDirection: TextDirection.ltr)..layout();
    pTp.paint(canvas, Offset(pos.dx - pTp.width / 2, pos.dy - pTp.height / 2));

    final dSpan = TextSpan(
      text: desc,
      style: const TextStyle(color: Colors.white70, fontSize: 8.5, fontWeight: FontWeight.bold),
    );
    final dTp = TextPainter(text: dSpan, textDirection: TextDirection.ltr)..layout();
    dTp.paint(canvas, Offset(pos.dx - dTp.width / 2, pos.dy + 14));
  }

  @override
  bool shouldRepaint(covariant _GeometricAdliyePainter oldDelegate) {
    return oldDelegate.selectedBlock != selectedBlock || oldDelegate.showRoute != showRoute;
  }
}
