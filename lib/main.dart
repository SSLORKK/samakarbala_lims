import 'package:flutter/material.dart';
import 'screens/serology_screen.dart';
import 'screens/pcr_screen.dart';
import 'screens/microbiology_screen.dart';
import 'screens/all_samples_screen.dart';
import 'package:get/get.dart';
import 'controllers/samples_store_controller.dart';
import 'package:flutter/foundation.dart';

void main() {
  // Enable web optimization
  if (kIsWeb) {
    runApp(LabLimsApp());
  } else {
    runApp(LabLimsApp());
  }
}

class LabLimsApp extends StatelessWidget {
  const LabLimsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Color(0xFF0B63D3); // professional blue
    final secondary = Color.fromARGB(171, 255, 255, 255);

  return GetMaterialApp(
      title: 'P-LIMS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: primary,
          secondary: secondary,
          surface: Colors.white,
        ),
        primaryColor: primary,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          elevation: 1,
          backgroundColor: Colors.white,
          foregroundColor: primary,
          iconTheme: IconThemeData(color: primary),
          titleTextStyle: TextStyle(color: primary, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        navigationRailTheme: NavigationRailThemeData(
          backgroundColor: Colors.white,
          selectedIconTheme: IconThemeData(color: primary),
          unselectedIconTheme: IconThemeData(color: Colors.grey[600]),
          selectedLabelTextStyle: TextStyle(color: primary, fontWeight: FontWeight.w600),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: EdgeInsets.symmetric(vertical: 8),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
          ),
        ),
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primary),
          bodyLarge: TextStyle(fontSize: 14, color: Colors.grey[800]),
        ),
      ),
      home: MainNavigation(),
      // register controllers
      builder: (context, child) {
        // ensure SamplesStoreController is available
        Get.put(SamplesStoreController());
        return child ?? const SizedBox.shrink();
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    AllSamplesScreen(),
    SerologyScreen(),
    PCRScreen(),
    MicrobiologyScreen(),
  ];

  final List<String> _titles = [
    "All Samples",
    "Serology",
    "PCR",
    "Microbiology",
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'P-LIMS',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            Text(
              _titles[_selectedIndex],
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.person_outline),
            onPressed: () {},
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            extended: true,
            minExtendedWidth: 180,
            backgroundColor: Colors.white,
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onItemTapped,
            leading: Padding(
              padding: const EdgeInsets.all(16.0),
              child: CircleAvatar(
                backgroundColor: Colors.indigo,
                child: Icon(Icons.biotech, color: Colors.white),
              ),
            ),
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.list_alt),
                label: Text('All Samples'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bloodtype),
                label: Text('Serology'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.science),
                label: Text('PCR'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.biotech),
                label: Text('Microbiology'),
              ),
            ],
          ),
          VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              child: _screens[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}