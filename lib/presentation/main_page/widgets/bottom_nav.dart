import 'package:flutter/material.dart';
ValueNotifier<int> indexChanged=ValueNotifier(0);
class BottomNavigationWidget extends StatelessWidget {
  const BottomNavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: indexChanged, builder: (context, int newIndex, _) {
       return BottomNavigationBar(
           type: BottomNavigationBarType.fixed,

           currentIndex: newIndex,
           onTap: (newIndex) {
             indexChanged.value=newIndex;
           },
           selectedItemColor: Colors.white,
           unselectedItemColor: Colors.grey.shade700,
           items: [
             BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
             BottomNavigationBarItem(icon: Icon(Icons.collections),label: 'New & Hot'),
             BottomNavigationBarItem(icon: Icon(Icons.emoji_emotions),label: 'Fast laugh'),
             BottomNavigationBarItem(icon: Icon(Icons.search),label: 'Search'),
             BottomNavigationBarItem(icon: Icon(Icons.download),label: 'Downloads'),
           ]);
    },);
  }
}
