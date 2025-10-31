// import 'package:flutter/material.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';

// class MyBottomNavBar extends StatelessWidget {
//   final int currentIndex;
//   final void Function(int) onTabChange;

//   const MyBottomNavBar({
//     super.key,
//     required this.currentIndex,
//     required this.onTabChange,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.background,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 8,
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//           child: GNav(
//             gap: 8,
//             selectedIndex: currentIndex,
//             onTabChange: onTabChange,
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//             tabs: const [
//               GButton(icon: Icons.home, text: 'Bible'),
//               GButton(icon: Icons.book, text: 'Devotions'),
//               GButton(icon: Icons.search, text: 'Quizzes'),
//               GButton(icon: Icons.settings, text: 'Settings'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
