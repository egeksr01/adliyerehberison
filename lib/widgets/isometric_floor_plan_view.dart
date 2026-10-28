import 'package:flutter/material.dart';
import 'dart:math' as math;

class IsometricFloorPlanView extends StatelessWidget {
  final String block;
  final int floor;
  final String? destinationName;
  final bool showLiveRoute;
  final int activeStep;

  const IsometricFloorPlanView({
    super.key,
    required this.block,
    required this.floor,
    this.destinationName,
    this.showLiveRoute = false,
    this.activeStep = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Custom Painter: Gerçek Kartal Adliyesi Blokları (E, A, D, C, H, B, G) Geometrik
            Positioned.fill(
              child: CustomPaint(
                painter: _KartalAdliyesiExactGeometryPainter(
                  activeBlock: block,
                  floor: floor,
                  destinationName: destinationName,
                  showLiveRoute: showLiveRoute,
                  activeStep: activeStep,
                ),
              ),
            ),

            // Sol Üst Rozet
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white24, width: 0.8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.apartment, color: Colors.amber, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      '$block • ${floor == 0 ? "Zemin Kat" : "$floor. Kat"}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Sağ Üst: Metro Rozeti
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.subway, color: Color(0xFFD32F2F), size: 14),
                    SizedBox(width: 4),
                    Text(
                      'METRO',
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

            // Sol Alt: Entegrasyon Bilgisi
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Kartal Adliyesi Yerleşkesi (A-B-C-D-E-G-H)',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KartalAdliyesiExactGeometryPainter extends CustomPainter {
  final String activeBlock;
  final int floor;
  final String? destinationName;
  final bool showLiveRoute;
  final int activeStep;

  _KartalAdliyesiExactGeometryPainter({
    required this.activeBlock,
    required this.floor,
    this.destinationName,
    required this.showLiveRoute,
    required this.activeStep,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Arka Plan
    final bgPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(0.0, -0.1),
        radius: 0.9,
        colors: [Color(0xFF243044), Color(0xFF0F172A)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Mimari Izgara Çizgileri
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.035)
      ..strokeWidth = 1;
    for (double x = 0; x < w; x += 22) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = 0; y < h; y += 22) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    void drawBlock({
      required Rect rect,
      required Color color,
      required String title,
      String? subtitle,
      bool highlight = false,
    }) {
      final fill = Paint()
        ..color = highlight ? color : color.withOpacity(0.85)
        ..style = PaintingStyle.fill;

      final stroke = Paint()
        ..color = highlight ? Colors.white : Colors.black.withOpacity(0.35)
        ..strokeWidth = highlight ? 2.5 : 1.2
        ..style = PaintingStyle.stroke;

      // Tam keskin dikdörtgen / kare
      canvas.drawRect(rect, fill);
      canvas.drawRect(rect, stroke);

      if (highlight) {
        canvas.drawRect(
          rect.inflate(3),
          Paint()
            ..color = Colors.white.withOpacity(0.3)
            ..strokeWidth = 3
            ..style = PaintingStyle.stroke,
        );
      }

      // Yazı
      final titleSpan = TextSpan(
        text: title,
        style: TextStyle(
          color: Colors.white,
          fontSize: highlight ? 12.0 : 10.5,
          fontWeight: FontWeight.w900,
          shadows: const [Shadow(color: Colors.black54, blurRadius: 4)],
        ),
      );
      final tp = TextPainter(text: titleSpan, textDirection: TextDirection.ltr)..layout();
      tp.paint(canvas, Offset(rect.center.dx - tp.width / 2, rect.center.dy - tp.height / 2 - (subtitle != null ? 5 : 0)));

      if (subtitle != null) {
        final subSpan = TextSpan(
          text: subtitle,
          style: const TextStyle(color: Colors.white70, fontSize: 8.0, fontWeight: FontWeight.bold),
        );
        final subTp = TextPainter(text: subSpan, textDirection: TextDirection.ltr)..layout();
        subTp.paint(canvas, Offset(rect.center.dx - subTp.width / 2, rect.center.dy + 4));
      }
    }

    // ==========================================
    // 1. E BLOK (Kuzey - Kare / Dikdörtgen)
    // ==========================================
    final eRect = Rect.fromLTWH(w * 0.40, h * 0.08, w * 0.20, h * 0.14);
    drawBlock(
      rect: eRect,
      color: const Color(0xFF3B82F6),
      title: 'E BLOK',
      subtitle: 'Kuzey Girişi',
      highlight: activeBlock.contains('E'),
    );

    // E - A Bağlantı Geçidi (Dikdörtgen)
    canvas.drawRect(
      Rect.fromLTWH(w * 0.47, h * 0.22, w * 0.06, h * 0.04),
      Paint()..color = const Color(0xFF60A5FA),
    );

    // ==========================================
    // 2. A BLOK (Mavi - 3 Segmentli Keskin Şerit)
    // ==========================================
    final aL = Rect.fromLTWH(w * 0.10, h * 0.25, w * 0.24, h * 0.13);
    final aC = Rect.fromLTWH(w * 0.34, h * 0.26, w * 0.32, h * 0.13);
    final aR = Rect.fromLTWH(w * 0.66, h * 0.25, w * 0.24, h * 0.13);
    const aColor = Color(0xFF1D4ED8);

    drawBlock(rect: aL, color: aColor, title: 'Kalem', subtitle: 'A-Sol');
    drawBlock(rect: aR, color: aColor, title: 'Duruşma S.', subtitle: 'A-Sağ');
    drawBlock(
      rect: aC,
      color: aColor,
      title: 'A BLOK (Ceza)',
      subtitle: '2. Kat Mahkemeler',
      highlight: activeBlock.contains('A'),
    );

    // Sol Otopark Simgesi
    _drawIconBadge(canvas, Offset(w * 0.05, h * 0.21), 'P', 'Kapalı Otopark');

    // ==========================================
    // 3. ORTA KORİDOR: D BLOK, C BLOK, H BLOK
    // ==========================================
    // D Blok (Turuncu Dikdörtgen)
    final dRect = Rect.fromLTWH(w * 0.12, h * 0.44, w * 0.26, h * 0.10);
    drawBlock(
      rect: dRect,
      color: const Color(0xFFEA580C),
      title: 'D BLOK',
      highlight: activeBlock.contains('D'),
    );

    // C Blok (Sarı Kare - Merkezi Atrium)
    final cRect = Rect.fromLTWH(w * 0.41, h * 0.42, w * 0.18, h * 0.14);
    drawBlock(
      rect: cRect,
      color: const Color(0xFFEAB308),
      title: 'C BLOK',
      subtitle: 'Merkez Atrium',
      highlight: activeBlock.contains('C'),
    );

    // C Blok iç Asansör/Şaft ızgarası
    canvas.drawRect(
      Rect.fromLTWH(w * 0.46, h * 0.45, w * 0.08, h * 0.08),
      Paint()..color = Colors.black26..style = PaintingStyle.stroke..strokeWidth = 1.2,
    );

    // H Blok (Gri Dikdörtgen)
    final hRect = Rect.fromLTWH(w * 0.62, h * 0.44, w * 0.26, h * 0.10);
    drawBlock(
      rect: hRect,
      color: const Color(0xFF64748B),
      title: 'H BLOK',
      highlight: activeBlock.contains('H'),
    );

    // D-C ve C-H Bağlantı Köprüleri
    final bridgePaint = Paint()..color = const Color(0xFF94A3B8);
    canvas.drawRect(Rect.fromLTWH(w * 0.38, h * 0.47, w * 0.03, h * 0.04), bridgePaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.59, h * 0.47, w * 0.03, h * 0.04), bridgePaint);
    // Dikey Şaftlar
    canvas.drawRect(Rect.fromLTWH(w * 0.48, h * 0.39, w * 0.04, h * 0.03), bridgePaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.48, h * 0.56, w * 0.04, h * 0.04), bridgePaint);

    // ==========================================
    // 4. B BLOK (Kırmızı - 3 Segmentli Keskin Şerit)
    // ==========================================
    final bL = Rect.fromLTWH(w * 0.10, h * 0.64, w * 0.24, h * 0.13);
    final bC = Rect.fromLTWH(w * 0.34, h * 0.63, w * 0.32, h * 0.13);
    final bR = Rect.fromLTWH(w * 0.66, h * 0.64, w * 0.24, h * 0.13);
    const bColor = Color(0xFFDC2626);

    drawBlock(rect: bL, color: bColor, title: 'Hukuk Kalem', subtitle: 'B-Sol');
    drawBlock(rect: bR, color: bColor, title: 'Duruşma S.', subtitle: 'B-Sağ');
    drawBlock(
      rect: bC,
      color: bColor,
      title: 'B BLOK (Hukuk)',
      subtitle: 'Güney Kapısı Girişi',
      highlight: activeBlock.contains('B'),
    );

    // ==========================================
    // 5. G BLOK (Mor - Sol Alt Dikdörtgen)
    // ==========================================
    final gRect = Rect.fromLTWH(w * 0.08, h * 0.80, w * 0.16, h * 0.11);
    drawBlock(
      rect: gRect,
      color: const Color(0xFF7E22CE),
      title: 'G BLOK',
      highlight: activeBlock.contains('G'),
    );

    // Açık Otopark Simgesi
    _drawIconBadge(canvas, Offset(w * 0.50, h * 0.84), 'P', 'Açık Otopark');

    // ==========================================
    // 6. CANLI ROTA ÇİZİMİ (B Kapısından A Blok Hedefe)
    // ==========================================
    if (showLiveRoute) {
      final pStart = Offset(w * 0.50, h * 0.76); // B Kapısı
      final pCenter = Offset(w * 0.50, h * 0.49); // C Atrium
      final pElevator = Offset(w * 0.50, h * 0.32); // A Blok Koridor
      final pTarget = Offset(w * 0.76, h * 0.31); // 3. Ağır Ceza

      final routePaint = Paint()
        ..color = const Color(0xFF00E676)
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.square
        ..strokeJoin = StrokeJoin.miter
        ..style = PaintingStyle.stroke;

      final path = Path();
      path.moveTo(pStart.dx, pStart.dy);
      path.lineTo(pCenter.dx, pCenter.dy);
      path.lineTo(pElevator.dx, pElevator.dy);
      path.lineTo(pTarget.dx, pTarget.dy);
      canvas.drawPath(path, routePaint);

      // Yön Okları
      _drawSquareArrow(canvas, pStart, pCenter);
      _drawSquareArrow(canvas, pCenter, pElevator);
      _drawSquareArrow(canvas, pElevator, pTarget);

      // Başlangıç Noktası (Yeşil Kare)
      final startPaint = Paint()..color = const Color(0xFF00C853);
      canvas.drawRect(Rect.fromCenter(center: pStart, width: 14, height: 14), startPaint);
      canvas.drawRect(Rect.fromCenter(center: pStart, width: 6, height: 6), Paint()..color = Colors.white);

      // Hedef Noktası (Kırmızı Kare Pin)
      final endPaint = Paint()..color = const Color(0xFFFF1744);
      canvas.drawRect(Rect.fromCenter(center: pTarget, width: 16, height: 16), endPaint);
      canvas.drawRect(Rect.fromCenter(center: pTarget, width: 6, height: 6), Paint()..color = Colors.white);

      // Hedef Etiketi
      final targetSpan = TextSpan(
        text: destinationName ?? '3. Ağır Ceza (2. Kat)',
        style: const TextStyle(color: Color(0xFFFF5252), fontSize: 9.5, fontWeight: FontWeight.w900),
      );
      final targetTp = TextPainter(text: targetSpan, textDirection: TextDirection.ltr)..layout();
      targetTp.paint(canvas, Offset(pTarget.dx - targetTp.width / 2, pTarget.dy + 12));

      // Kullanıcı Canlı Konumu (Mavi Kare)
      Offset userPos;
      if (activeStep == 0) {
        userPos = pStart;
      } else if (activeStep == 1) {
        userPos = Offset(pCenter.dx, (pCenter.dy + pElevator.dy) / 2);
      } else if (activeStep == 2) {
        userPos = pElevator;
      } else {
        userPos = pTarget;
      }

      // Kullanıcı Haresi
      canvas.drawRect(
        Rect.fromCenter(center: userPos, width: 24, height: 24),
        Paint()..color = const Color(0xFF03A9F4).withOpacity(0.3),
      );
      canvas.drawRect(
        Rect.fromCenter(center: userPos, width: 14, height: 14),
        Paint()..color = const Color(0xFF0288D1),
      );
      canvas.drawRect(
        Rect.fromCenter(center: userPos, width: 6, height: 6),
        Paint()..color = Colors.white,
      );

      // "Siz" Rozeti
      final sizRect = Rect.fromCenter(center: Offset(userPos.dx + 24, userPos.dy - 10), width: 28, height: 16);
      canvas.drawRect(sizRect, Paint()..color = const Color(0xFF01579B));
      final sizSpan = const TextSpan(
        text: 'Siz',
        style: TextStyle(color: Colors.white, fontSize: 9.0, fontWeight: FontWeight.bold),
      );
      final sizTp = TextPainter(text: sizSpan, textDirection: TextDirection.ltr)..layout();
      sizTp.paint(canvas, Offset(sizRect.center.dx - sizTp.width / 2, sizRect.center.dy - sizTp.height / 2));
    }
  }

  void _drawSquareArrow(Canvas canvas, Offset from, Offset to) {
    final mid = Offset((from.dx + to.dx) / 2, (from.dy + to.dy) / 2);
    final angle = math.atan2(to.dy - from.dy, to.dx - from.dx);
    final p = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final path = Path();
    const len = 7.0;
    path.moveTo(mid.dx, mid.dy);
    path.lineTo(mid.dx - len * math.cos(angle - math.pi / 4), mid.dy - len * math.sin(angle - math.pi / 4));
    path.lineTo(mid.dx - len * math.cos(angle + math.pi / 4), mid.dy - len * math.sin(angle + math.pi / 4));
    path.close();
    canvas.drawPath(path, p);
  }

  void _drawIconBadge(Canvas canvas, Offset pos, String text, String label) {
    final rect = Rect.fromCenter(center: pos, width: 18, height: 18);
    canvas.drawRect(rect, Paint()..color = Colors.white);
    final span = TextSpan(
      text: text,
      style: const TextStyle(color: Color(0xFF0288D1), fontSize: 11, fontWeight: FontWeight.w900),
    );
    final tp = TextPainter(text: span, textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, Offset(pos.dx - tp.width / 2, pos.dy - tp.height / 2));

    final lSpan = TextSpan(
      text: label,
      style: const TextStyle(color: Colors.white70, fontSize: 8.0, fontWeight: FontWeight.bold),
    );
    final lTp = TextPainter(text: lSpan, textDirection: TextDirection.ltr)..layout();
    lTp.paint(canvas, Offset(pos.dx - lTp.width / 2, pos.dy + 11));
  }

  @override
  bool shouldRepaint(covariant _KartalAdliyesiExactGeometryPainter oldDelegate) => true;
}
