
// import 'package:flutter/material.dart';
// import 'package:warungly/widget/nav_bottom_seller.dart';

// class SellerBaseScreen extends StatefulWidget {
//   final Widget child;
//   final int currentIndex;

//   const SellerBaseScreen({
//     super.key,
//     required this.child,
//     required this.currentIndex,
//   });

//   @override
//   State<SellerBaseScreen> createState() => _SellerBaseScreenState();
// }

// class _SellerBaseScreenState extends State<SellerBaseScreen> {
//   final Color primaryGreen = const Color(0xFF62BC71);
//   final Color textDark = const Color(0xFF1A1A1A);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Row(
//           children: [
          
//             const SizedBox(width: 4),
//             Text(
//               'Food',
//               style: TextStyle(color: textDark, fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             Text(
//               'ResQ',
//               style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Badge(
//               alignment: Alignment(0.6, -0.6),
//               backgroundColor: Colors.red,
//               child: Icon(Icons.notifications_none, color: Colors.black54),
//             ),
//             onPressed: () {},
//           ),
//           const Padding(
//             padding: EdgeInsets.only(right: 16.0),
//             child: CircleAvatar(
//               radius: 18,
//               backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100'),
//             ),
//           ),
//         ],
//       ),
//       body: widget.child,
//       bottomNavigationBar: CustomBottomNav(
//         currentIndex: widget.currentIndex,
//         onTap: (index) {
//           _navigateToPage(index);
//         },
//       ),
//     );
//   }

//   void _navigateToPage(int index) {
//     switch (index) {
//       case 0:
//         Navigator.pushReplacementNamed(context, '/seller-home');
//         break;
//       case 1:
//         Navigator.pushReplacementNamed(context, '/seller-orders');
//         break;
//       case 2:
//         Navigator.pushReplacementNamed(context, '/seller-products');
//         break;
//       case 3:
//         Navigator.pushReplacementNamed(context, '/seller-reports');
//         break;
//       default:
//         break;
//     }
//   }
// }