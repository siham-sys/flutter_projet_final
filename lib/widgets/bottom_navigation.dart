import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const BottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF087F45),
      unselectedItemColor: Colors.grey,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: const [
        BottomNavigationBarItem(
          icon: Text('🏠', style: TextStyle(fontSize: 26)),
          label: 'Accueil',
        ),
        BottomNavigationBarItem(
          icon: Text('🔍', style: TextStyle(fontSize: 26)),
          label: 'Recherche',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite, size: 27),
          label: 'Favoris',
        ),
        BottomNavigationBarItem(
          icon: Text('🧳', style: TextStyle(fontSize: 26)),
          label: 'Mon voyage',
        ),
      ],
    );
  }
}