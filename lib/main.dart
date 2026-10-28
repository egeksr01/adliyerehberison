import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/floor_plan_screen.dart';
import 'screens/directory_screen.dart';
import 'screens/route_plan_screen.dart';
import 'screens/settings_favorites_screen.dart';
import 'screens/transport_entrances_screen.dart';
import 'screens/notifications_support_screen.dart';
import 'models/adliye_unit.dart';

void main() {
  runApp(const AdliyeRehberiApp());
}

class AdliyeRehberiApp extends StatelessWidget {
  const AdliyeRehberiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kartal Adliyesi Bina İçi Navigasyon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF0F1E36),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F1E36),
          primary: const Color(0xFF0F1E36),
          secondary: const Color(0xFFE53935),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentTab = 0;

  void _navigateToRoute(AdliyeUnit unit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RoutePlanScreen(selectedUnit: unit),
      ),
    );
  }

  void _openTransportScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransportEntrancesScreen(onSelectUnit: _navigateToRoute),
      ),
    );
  }

  void _openNotificationsScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsSupportScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onTabSelected: (i) {
          if (i == 4) {
            _openTransportScreen();
          } else {
            setState(() => _currentTab = i);
          }
        },
        onStartNavigation: _navigateToRoute,
        onOpenNotifications: _openNotificationsScreen,
        onOpenTransport: _openTransportScreen,
      ),
      FloorPlanScreen(onSelectUnit: _navigateToRoute),
      DirectoryScreen(onSelectUnit: _navigateToRoute),
      SettingsFavoritesScreen(onSelectUnit: _navigateToRoute),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentTab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        onDestinationSelected: (i) => setState(() => _currentTab = i),
        backgroundColor: Colors.white,
        elevation: 2,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Anasayfa'),
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Haritalar'),
          NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Arama'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Ayarlar'),
        ],
      ),
    );
  }
}
