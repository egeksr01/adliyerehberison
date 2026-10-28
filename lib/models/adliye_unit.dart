class AdliyeUnit {
  final String id;
  final String name;
  final String block; // A Blok, B Blok, etc.
  final int floor; // 0: Zemin, 1: 1. Kat, 2: 2. Kat, etc.
  final String category; // Mahkemeler, Savcılık, İcra Daireleri, Sosyal Alanlar, Vezneler, Danışma
  final String description;
  final String roomNumber;
  final double mapX; // 0.0 - 1.0 relative coordinates on floor plan
  final double mapY;

  const AdliyeUnit({
    required this.id,
    required this.name,
    required this.block,
    required this.floor,
    required this.category,
    this.description = '',
    this.roomNumber = '',
    this.mapX = 0.5,
    this.mapY = 0.5,
  });

  String get floorLabel {
    if (floor == 0) return 'Zemin Kat';
    if (floor < 0) return '${floor.abs()}. Bodrum Kat';
    return '$floor. Kat';
  }

  String get fullLocation => '$block, $floorLabel (No: $roomNumber)';
}

class NavigationStep {
  final String instruction;
  final String subDetail;
  final String iconType; // straight, turn_right, turn_left, elevator, stairs
  final int distanceMeters;

  const NavigationStep({
    required this.instruction,
    required this.subDetail,
    required this.iconType,
    required this.distanceMeters,
  });
}
