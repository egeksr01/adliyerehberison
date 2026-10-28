import '../models/adliye_unit.dart';

class MockData {
  static const List<String> blocks = ['A BLOK', 'B BLOK', 'C BLOK', 'D BLOK', 'E BLOK'];
  static const List<String> floors = ['Zemin Kat', '1. Kat', '2. Kat', '3. Kat', '4. Kat'];

  static const List<String> categories = [
    'Mahkemeler',
    'Savcılık',
    'İcra Daireleri',
    'Sosyal Alanlar',
    'Vezneler & Ön Büro',
  ];

  static const List<AdliyeUnit> allUnits = [
    // Mahkemeler (2. Kat - A Blok ağırlıklı)
    AdliyeUnit(
      id: 'm1',
      name: '1. Asliye Ceza Mahkemesi',
      block: 'A BLOK',
      floor: 2,
      category: 'Mahkemeler',
      description: 'Duruşma Salonu ve Kalem',
      roomNumber: 'A-214',
      mapX: 0.42,
      mapY: 0.38,
    ),
    AdliyeUnit(
      id: 'm2',
      name: '2. Ağır Ceza Mahkemesi',
      block: 'A BLOK',
      floor: 2,
      category: 'Mahkemeler',
      description: 'Duruşma Salonu, Kalem ve Hakim Odası',
      roomNumber: 'A-220',
      mapX: 0.52,
      mapY: 0.35,
    ),
    AdliyeUnit(
      id: 'm3',
      name: '3. Asliye Ceza Mahkemesi',
      block: 'A BLOK',
      floor: 2,
      category: 'Mahkemeler',
      description: 'Duruşma Salonu ve Hakim Odası',
      roomNumber: 'A-235',
      mapX: 0.62,
      mapY: 0.58,
    ),
    AdliyeUnit(
      id: 'm3_agir',
      name: '3. Ağır Ceza Mahkemesi',
      block: 'A BLOK',
      floor: 2,
      category: 'Mahkemeler',
      description: 'Ağır Ceza Duruşma Salonu',
      roomNumber: 'A-238',
      mapX: 0.58,
      mapY: 0.53,
    ),
    AdliyeUnit(
      id: 'm4',
      name: '4. Ağır Ceza Mahkemesi',
      block: 'B BLOK',
      floor: 2,
      category: 'Mahkemeler',
      description: 'Duruşma Salonu',
      roomNumber: 'B-210',
      mapX: 0.48,
      mapY: 0.62,
    ),
    AdliyeUnit(
      id: 'm5',
      name: '1. Sulh Hukuk Mahkemesi',
      block: 'C BLOK',
      floor: 1,
      category: 'Mahkemeler',
      description: 'Hukuk Mahkemeleri Kalemi',
      roomNumber: 'C-104',
      mapX: 0.35,
      mapY: 0.45,
    ),

    // Savcılık
    AdliyeUnit(
      id: 's1',
      name: 'Cumhuriyet Başsavcılığı Müracaat',
      block: 'A BLOK',
      floor: 0,
      category: 'Savcılık',
      description: 'Bürolar, ifade, suç duyurusu ve müracaat işlemleri',
      roomNumber: 'Z-12',
      mapX: 0.30,
      mapY: 0.40,
    ),
    AdliyeUnit(
      id: 's2',
      name: 'Hazırlık Soruşturma Bürosu',
      block: 'B BLOK',
      floor: 1,
      category: 'Savcılık',
      description: 'Savcı odaları ve kalem',
      roomNumber: 'B-118',
      mapX: 0.50,
      mapY: 0.42,
    ),
    AdliyeUnit(
      id: 's3',
      name: 'Uzlaştırma Bürosu',
      block: 'A BLOK',
      floor: 1,
      category: 'Savcılık',
      description: 'Ceza uzlaştırma görüşme odaları',
      roomNumber: 'A-140',
      mapX: 0.60,
      mapY: 0.48,
    ),

    // İcra Daireleri
    AdliyeUnit(
      id: 'i1',
      name: 'Genel İcra Dairesi (Müdürlük)',
      block: 'C BLOK',
      floor: 0,
      category: 'İcra Daireleri',
      description: 'İcra müdürlükleri, harç veznesi ve dosya inceleme',
      roomNumber: 'Z-80',
      mapX: 0.70,
      mapY: 0.35,
    ),
    AdliyeUnit(
      id: 'i2',
      name: 'Gayrimenkul Satış İcra Dairesi',
      block: 'C BLOK',
      floor: 0,
      category: 'İcra Daireleri',
      description: 'İhale ve satış işlemleri salonu',
      roomNumber: 'Z-85',
      mapX: 0.75,
      mapY: 0.40,
    ),

    // Vezneler & Ön Büro
    AdliyeUnit(
      id: 'v1',
      name: 'Merkezi Harç ve Masraf Veznesi',
      block: 'A BLOK',
      floor: 0,
      category: 'Vezneler & Ön Büro',
      description: 'Dava açılış harçları, teminat ve dosya masrafları',
      roomNumber: 'Z-05',
      mapX: 0.25,
      mapY: 0.65,
    ),
    AdliyeUnit(
      id: 'v2',
      name: 'Ön Büro ve Danışma Masası',
      block: 'A BLOK',
      floor: 0,
      category: 'Vezneler & Ön Büro',
      description: 'Evrak kabul, yönlendirme ve barkod teslim',
      roomNumber: 'Giriş Holü',
      mapX: 0.22,
      mapY: 0.70,
    ),

    // Sosyal Alanlar & Servisler
    AdliyeUnit(
      id: 'so1',
      name: 'Merkezi Kafeterya & Yemekhane',
      block: 'B BLOK',
      floor: 0,
      category: 'Sosyal Alanlar',
      description: 'Sıcak yemek, çay/kahve ve dinlenme alanı',
      roomNumber: 'Z-Kafeterya',
      mapX: 0.55,
      mapY: 0.75,
    ),
    AdliyeUnit(
      id: 'so2',
      name: 'Bay / Bayan Mescit',
      block: 'A BLOK',
      floor: -1,
      category: 'Sosyal Alanlar',
      description: 'İbadethane ve abdesthane',
      roomNumber: 'Bodrum - 1',
      mapX: 0.30,
      mapY: 0.85,
    ),
    AdliyeUnit(
      id: 'so3',
      name: 'Bankamatikler (ATM Alanı)',
      block: 'A BLOK',
      floor: 0,
      category: 'Sosyal Alanlar',
      description: 'Vakıfbank, Halkbank, Ziraat, İş Bankası',
      roomNumber: 'Protokol Yanı',
      mapX: 0.18,
      mapY: 0.50,
    ),
    AdliyeUnit(
      id: 'so4',
      name: 'Baro Odası ve Kütüphane',
      block: 'A BLOK',
      floor: 1,
      category: 'Sosyal Alanlar',
      description: 'İstanbul Barosu avukat çalışma salonu',
      roomNumber: 'A-102',
      mapX: 0.40,
      mapY: 0.52,
    ),
  ];

  static List<NavigationStep> getStepsTo(AdliyeUnit unit) {
    if (unit.floor == 2) {
      return const [
        NavigationStep(
          instruction: 'Giriş kapısından güvenlik kontrolünü geçin',
          subDetail: 'A Blok ana giriş turnikelerinden içeri girin',
          iconType: 'straight',
          distanceMeters: 25,
        ),
        NavigationStep(
          instruction: 'DÜZ İLERLEYİN',
          subDetail: '15 metre sonra sağdaki asansörü kullanarak 2. Kata çıkın.',
          iconType: 'turn_right',
          distanceMeters: 45,
        ),
        NavigationStep(
          instruction: 'Asansörle 2. Kata çıkın, sağa dönün.',
          subDetail: 'Koridor boyunca 3. Asliye Ceza Mahkemesi yön levhalarını takip edin',
          iconType: 'elevator',
          distanceMeters: 60,
        ),
        NavigationStep(
          instruction: 'Hedefe Ulaştınız',
          subDetail: 'Hedef sağınızda kalmaktadır.',
          iconType: 'flag',
          distanceMeters: 50,
        ),
      ];
    } else if (unit.floor == 0) {
      return const [
        NavigationStep(
          instruction: 'Giriş kapısından hol alanına ilerleyin',
          subDetail: 'Ana giriş kapısından 20m düz ilerleyin',
          iconType: 'straight',
          distanceMeters: 20,
        ),
        NavigationStep(
          instruction: 'Danışma ve Vezneler koridoruna sapın',
          subDetail: 'Giriş katında koridor boyunca tabelaları izleyin',
          iconType: 'turn_left',
          distanceMeters: 35,
        ),
        NavigationStep(
          instruction: 'Hedefe ulaştınız',
          subDetail: 'Birim sol hizada yer almaktadır',
          iconType: 'flag',
          distanceMeters: 15,
        ),
      ];
    } else {
      return [
        const NavigationStep(
          instruction: 'Giriş holünden merkezi merdiven veya asansöre gidin',
          subDetail: 'Turnikeleri geçip merkezi lobiye yönelin',
          iconType: 'straight',
          distanceMeters: 30,
        ),
        NavigationStep(
          instruction: '${unit.floorLabel} seviyesine çıkın',
          subDetail: '${unit.block} bağlantı köprüsünü takip edin',
          iconType: 'elevator',
          distanceMeters: 55,
        ),
        NavigationStep(
          instruction: '${unit.name} birimine ulaştınız',
          subDetail: 'Oda No: ${unit.roomNumber}',
          iconType: 'flag',
          distanceMeters: 25,
        ),
      ];
    }
  }
}
