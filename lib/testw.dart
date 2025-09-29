// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:galaxy18/app_exports.dart';

// import 'core/services/custom_background_controller.dart';

// // --------------------------- Main App ---------------------------
// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Galaxy18',
//       theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
//       home: WelcomeScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // --------------------------- Welcome Screen ---------------------------
// class WelcomeScreen extends StatefulWidget {
//   @override
//   _WelcomeScreenState createState() => _WelcomeScreenState();
// }

// class _WelcomeScreenState extends State<WelcomeScreen>
//     with TickerProviderStateMixin {
//   final CustomBackgroundController backgroundController = Get.put(
//     CustomBackgroundController(),
//   );

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => Scaffold(
//         body: Container(
//           width: backgroundController.width.value,
//           height: backgroundController.height.value,
//           decoration: backgroundController.decoration,
//           child: Column(
//             children: [
//               _buildStatusBar(),
//               _buildHeader(),
//               Expanded(child: _buildMainContent()),
//               // _buildFooter(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildStatusBar() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             '9:41',
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 17,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           Row(
//             children: [
//               Icon(Icons.signal_cellular_4_bar, color: Colors.black, size: 18),
//               SizedBox(width: 4),
//               Icon(Icons.wifi, color: Colors.black, size: 18),
//               SizedBox(width: 4),
//               Container(
//                 width: 24,
//                 height: 12,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Galaxy18',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'welcome back',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMainContent() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(30),
//           topRight: Radius.circular(30),
//         ),
//       ),
//       child: Column(
//         children: [
//           SizedBox(height: 40),
//           _buildLogo(),
//           SizedBox(height: 40),
//           _buildLoginForm(),
//         ],
//       ),
//     );
//   }

//   Widget _buildLogo() {
//     return Container(
//       width: 150,
//       height: 150,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 5,
//             blurRadius: 15,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Center(
//         child: Text(
//           'Galaxy18',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLoginForm() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 30),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'register/login',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF4A90E2),
//             ),
//           ),
//           SizedBox(height: 20),
//           Text(
//             'input your phone number',
//             style: TextStyle(fontSize: 16, color: Colors.grey[700]),
//           ),
//           SizedBox(height: 15),
//           TextField(
//             keyboardType: TextInputType.phone,
//             decoration: InputDecoration(
//               prefixIcon: Icon(Icons.phone, color: Colors.grey[600]),
//               hintText: '20XXXXXXXX',
//               hintStyle: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey[500],
//                 letterSpacing: 1,
//               ),
//               filled: true,
//               fillColor: Colors.grey[100],
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Color(0xFF4A90E2), width: 2),
//               ),
//               contentPadding: EdgeInsets.symmetric(
//                 horizontal: 15,
//                 vertical: 15,
//               ),
//             ),
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.black,
//               letterSpacing: 1,
//             ),
//           ),
//           SizedBox(height: 30),
//           Container(
//             width: double.infinity,
//             height: 50,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF7B68EE), Color(0xFF4A90E2)],
//               ),
//               borderRadius: BorderRadius.circular(25),
//               boxShadow: [
//                 BoxShadow(
//                   color: Color(0xFF4A90E2).withOpacity(0.3),
//                   spreadRadius: 2,
//                   blurRadius: 10,
//                   offset: Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(25),
//                 onTap: () {
//                   print('Send OTP pressed');
//                 },
//                 child: Center(
//                   child: Text(
//                     'ส่ง OTP',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
