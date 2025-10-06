// EventCard(
//   title: 'Emergency Response Training',
//   location: 'SRCS Training Center, Khartoum',
//   date: '15-12-2024',
//   time: '09:00 AM',
//   volunteercount: '20',
//   buttontext: 'Join Events',
//   route: Eventdetails(),
// ),
// SizedBox(height: 15),
// EventCard(
//   title: 'Blood Donation Drive',
//   location: 'University of Khartoum',
//   date: '18-12-2024',
//   time: '12:00 AM',
//   volunteercount: '12',
//   buttontext: 'Join Events',
//   route: Eventdetails(),
// ),
// SizedBox(height: 15),
// EventCard(
//   title: 'Food Distributon',
//   location: 'Juba\'s Turn',
//   date: '21-12-2024',
//   time: '7:00 PM',
//   volunteercount: '12',
//   buttontext: 'Join Events',
//   route: Eventdetails(),
// ),

// return Column(
//   children: [
//     VolunteerCard(
//       name: 'Mohammed Esameldin',
//       email: 'kp4@gmail.com',
//       skills: 'Programming, Sleeping',
//       eventscontributed: '12',
//       hourscontributed: '48',
//     ),

//     SizedBox(height: 20),

//     VolunteerCard(
//       name: 'Mohammed Alfatih',
//       email: 'moalfatih@gmail.com',
//       skills: 'First aid, IT',
//       eventscontributed: '8',
//       hourscontributed: '32',
//     ),

//     SizedBox(height: 20),

//     VolunteerCard(
//       name: 'Lionel Messi',
//       email: 'Lm10@gmail.com',
//       skills: 'Football , Dribilling',
//       eventscontributed: '8',
//       hourscontributed: '16',
//     ),
//   ],
// );

// Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//               StatCard(
//               title: 'Active Volunteers',
//               stat: '156',
//               icon: Icons.people_outline,
//               iconcolor: Colors.red,
//               iconcontainercolor: Color.fromARGB(255, 255, 233, 233)),

//               StatCard(
//               title: 'Total Events',
//               stat: '24',
//               icon: Icons.event_outlined,
//               iconcolor: Colors.green,
//               iconcontainercolor: Color.fromARGB(255, 207, 238, 211))

//             ],),

//             SizedBox(height: 15,),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//               StatCard(
//               title: 'Total Hours',
//               stat: '1,240',
//               icon: Icons.people_outline,
//               iconcolor: Colors.red,
//               iconcontainercolor: Color.fromARGB(255, 255, 233, 233)),

//               StatCard(
//               title: 'Participation',
//               stat: '76%',
//               icon: Icons.event_outlined,
//               iconcolor: Colors.green,
//               iconcontainercolor: Color.fromARGB(255, 207, 238, 211))

//             ],),

// return SizedBox(
//   height: 300,
//   width: 300,
//   child: BarChart(
//     BarChartData(
//       titlesData: FlTitlesData(
//         topTitles: AxisTitles(
//           sideTitles: SideTitles(showTitles: false),
//         ),
//         rightTitles: AxisTitles(
//           sideTitles: SideTitles(showTitles: false),
//         ),
//         leftTitles: AxisTitles(
//           sideTitles: SideTitles(showTitles: true, reservedSize: 50),
//         ),
//         bottomTitles: AxisTitles(
//           sideTitles: SideTitles(
//             showTitles: true,
//             getTitlesWidget: (value, meta) {
//               switch (value.toInt()) {
//                 case 0:
//                   return const Text("Community");
//                 case 1:
//                   return const Text("Medium");
//                 case 2:
//                   return const Text("High");
//                 case 3:
//                   return const Text("High");
//                 case 4:
//                   return const Text("High");
//                 default:
//                   return const SizedBox.shrink();
//               }
//             },
//           ),
//         ),
//       ),
//       minY: 0,
//       maxY: 100,
//       barGroups: [
//         BarChartGroupData(
//           x: 0,
//           barRods: [
//             BarChartRodData(toY: 5, color: Colors.blue, width: 18),
//           ],
//         ),
//         BarChartGroupData(
//           x: 1,
//           barRods: [
//             BarChartRodData(toY: 8, color: Colors.blue, width: 18),
//           ],
//         ),
//         BarChartGroupData(
//           x: 2,
//           barRods: [
//             BarChartRodData(toY: 3, color: Colors.blue, width: 18),
//           ],
//         ),
//         BarChartGroupData(
//           x: 3,
//           barRods: [
//             BarChartRodData(toY: 10, color: Colors.blue, width: 18),
//           ],
//         ),
//       ],
//     ),
//   ),
// );

// return Container(
//   padding: EdgeInsets.all(25),
//   height: 600,
//   width: double.infinity,
//   decoration: BoxDecoration(
//     border: Border.all(color: Colors.grey.shade400),
//     borderRadius: BorderRadius.circular(12),
//   ),
//   child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         'Skills Distribution',
//         style: GoogleFonts.poppins(
//           fontWeight: FontWeight.w500,
//           fontSize: 20,
//         ),
//       ),
//       SizedBox(height: 30),
//       Center(
//         child: Container(
//           height: 300,
//           width: 300,
//           child: PieChart(
//             PieChartData(
//               sections: [
//                 PieChartSectionData(
//                   value: 10,
//                   color: Colors.red,
//                   radius: 70,
//                 ),
//                 PieChartSectionData(
//                   value: 20,
//                   color: Colors.purple,
//                   radius: 70,
//                 ),
//                 PieChartSectionData(
//                   value: 30,
//                   color: Colors.orange,
//                   radius: 70,
//                 ),
//                 PieChartSectionData(
//                   value: 40,
//                   color: Colors.blue,
//                   radius: 70,
//                 ),
//                 PieChartSectionData(
//                   value: 40,
//                   color: Colors.green,
//                   radius: 70,
//                 ),
//               ],
//               centerSpaceRadius: 50,
//             ),
//           ),
//         ),
//       ),
//       PieChartKey(
//         skill: 'Medical',
//         numberofvolunteers: '44',
//         color: Colors.red,
//       ),

//       SizedBox(height: 10),
//       PieChartKey(
//         skill: 'Emergency Response',
//         numberofvolunteers: '64',
//         color: Colors.green,
//       ),
//       SizedBox(height: 10),
//       PieChartKey(
//         skill: 'Translation',
//         numberofvolunteers: '74',
//         color: Colors.orange,
//       ),
//       SizedBox(height: 10),
//       PieChartKey(
//         skill: 'IT support',
//         numberofvolunteers: '54',
//         color: Colors.blue,
//       ),
//       SizedBox(height: 10),
//       PieChartKey(
//         skill: 'Other',
//         numberofvolunteers: '56',
//         color: Colors.purple,
//       ),
//     ],
//   ),
// );

// class CustomLineChart extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return LineChart(
//       LineChartData(
//         minY: 0,
//         maxY: 100,
//         gridData: FlGridData(show: true), // grid lines
//         titlesData: FlTitlesData(
//           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           leftTitles: AxisTitles(
//             sideTitles: SideTitles(showTitles: true, reservedSize: 40),
//           ),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               interval: 1,
//               getTitlesWidget: (value, meta) {
//                 switch (value.toInt()) {
//                   case 0:
//                     return Text('Jan');

//                   case 1:
//                     return Text('Feb');

//                   case 2:
//                     return Text('Mar');

//                   case 3:
//                     return Text('Apr');

//                   case 4:
//                     return Text('May');

//                   case 5:
//                     return Text('Jun');

//                   case 6:
//                     return Text('Jul');

//                   case 7:
//                     return Text('Aug');

//                   case 8:
//                     return Text('Sep');

//                   case 9:
//                     return Text('Oct');

//                   case 10:
//                     return Text('Nov');

//                   case 11:
//                     return Text('Dec');

//                   default:
//                     return Text("");
//                 }
//               },
//             ),
//           ),
//         ), // axis titles
//         borderData: FlBorderData(show: true),
//         lineBarsData: [
//           LineChartBarData(
//             spots: [
//               FlSpot(0, 20),
//               FlSpot(1, 45),
//               FlSpot(2, 57),
//               FlSpot(3, 52),
//               FlSpot(4, 78),
//               FlSpot(5, 46),
//               FlSpot(6, 45),
//               FlSpot(7, 31),
//               FlSpot(8, 23),
//               FlSpot(9, 41),
//               FlSpot(10, 26),
//               FlSpot(11, 45),
//             ],
//             isCurved: true,
//             color: Colors.red,
//             barWidth: 4,
//             dotData: FlDotData(show: true),
//           ),
//         ],
//       ),
//     );
//   }
// }
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   height: 170,
//                   width: 190,
//                   padding: EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Color.fromARGB(255, 255, 233, 233),
//                         ),
//                         child: Icon(
//                           Icons.people_outline,
//                           size: 30,
//                           color: CupertinoColors.destructiveRed,
//                         ),
//                       ),
//                       SizedBox(height: 10),

//                       Text(
//                         '156',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 25,
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Text(
//                         'Total Volunteers',
//                         style: GoogleFonts.poppins(
//                           fontSize: 18,
//                           color: Colors.black87,
//                           fontWeight: FontWeight.w300,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   height: 170,
//                   width: 190,
//                   padding: EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Color.fromARGB(255, 207, 238, 211),
//                         ),
//                         child: Icon(
//                           Icons.event_outlined,
//                           size: 30,
//                           color: Colors.green,
//                         ),
//                       ),
//                       SizedBox(height: 10),

//                       Text(
//                         '1,240',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 25,
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Text(
//                         'Total Hours',
//                         style: GoogleFonts.poppins(
//                           fontSize: 18,
//                           color: Colors.black87,
//                           fontWeight: FontWeight.w300,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),
//             Container(
//               padding: EdgeInsets.symmetric(vertical: 40, horizontal: 30),
//               height: 280,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Recent Activity',
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 18,
//                     ),
//                   ),

//                   SizedBox(height: 40),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Emergency Training completed',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w400,
//                           fontSize: 16,
//                         ),
//                       ),
//                       Text(
//                         '2h ago',
//                         style: GoogleFonts.poppins(
//                           color: Colors.grey.shade600,
//                           fontWeight: FontWeight.w400,
//                           fontSize: 15,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         '5 new volunteer registration',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w400,
//                           fontSize: 16,
//                         ),
//                       ),
//                       Text(
//                         '1d ago',
//                         style: GoogleFonts.poppins(
//                           color: Colors.grey.shade600,
//                           fontWeight: FontWeight.w400,
//                           fontSize: 15,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Blood Donation drive scheduled',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w400,
//                           fontSize: 16,
//                         ),
//                       ),
//                       Text(
//                         '2d ago',
//                         style: GoogleFonts.poppins(
//                           color: Colors.grey.shade600,
//                           fontWeight: FontWeight.w400,
//                           fontSize: 15,
//                         ),// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/models/Cards.dart';

// class VolunteerDetails extends StatelessWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerDetails({super.key, required this.volunteer});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Volunteer Details'),
//         backgroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               // Top volunteer info card (profile later)
//               FullVolunteerCard(
//                 name: volunteer['fullname'] ?? 'Unknown',
//                 email: volunteer['email'] ?? 'No email',
//                 phone: volunteer['phone'] ?? 'No phone',
//                 location: volunteer['location'] ?? 'No location',
//                 profileimage: '',
//                 // profileimage: volunteer['profileimage'] ?? 'images/Logo.png', // add later
//               ),

//               const SizedBox(height: 20),

//               // Skills card
//               Container(
//                 padding: const EdgeInsets.all(30),
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Skills',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     Text(
//                       volunteer['skills'] ?? 'No skills listed',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 18,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Stats row
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   StatCard(
//                     title: 'Volunteer Id',
//                     stat: volunteer['id']?.toString() ?? 'N/A',
//                     icon: Icons.numbers_rounded,
//                     iconcolor: Colors.red,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       255,
//                       233,
//                       233,
//                     ),
//                   ),
//                   StatCard(
//                     title: 'Total Events',
//                     stat: volunteer['events_contributed']?.toString() ?? '0',
//                     icon: Icons.event_outlined,
//                     iconcolor: Colors.green,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       207,
//                       238,
//                       211,
//                     ),
//                   ),
//                   StatCard(
//                     title: 'Hours Contributed',
//                     stat: volunteer['hours_contributed']?.toString() ?? '0',
//                     icon: Icons.access_time,
//                     iconcolor: Colors.blue,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       227,
//                       238,
//                       255,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

//  Container(
//                   padding: EdgeInsets.all(8),
//                   height: 50,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     color: Colors.grey.shade100,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       FilledButton(
//                         onPressed: () {
//                           setState(() {
//                             activeSection = 'events';
//                           });
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,

//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text(
//                           'Events',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),

//                       FilledButton(
//                         onPressed: () {
//                           setState(() {
//                             activeSection = 'volunteers';
//                           });
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,

//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text(
//                           'Volunteers',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),

//                       FilledButton(
//                         onPressed: () {
//                           setState(() {
//                             activeSection = 'reports';
//                           });
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,

//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text(
//                           'Reports',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 // _buildSection(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

// Widget _buildSection() {
//   switch (activeSection) {
//     case 'events':
//       return Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Manage Events',
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                 ),
//               ),
//               FilledButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => CreateTask()),
//                   );
//                 },
//                 style: FilledButton.styleFrom(
//                   backgroundColor: const Color.fromARGB(255, 207, 33, 20),
//                   padding: EdgeInsets.all(10),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.add, size: 25),
//                     SizedBox(width: 10),
//                     Text(
//                       'Create',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: 20),
//           AdminEventList(),
//         ],
//       );

//     case 'volunteers':
//       return VolunteerList();

//     case 'reports':
//     default:
//       return Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Analytics',
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                 ),
//               ),
//               FilledButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => FullReport()),
//                   );
//                 },
//                 style: FilledButton.styleFrom(
//                   backgroundColor: const Color.fromARGB(255, 207, 33, 20),
//                   padding: EdgeInsets.all(10),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.description_outlined, size: 25),
//                     SizedBox(width: 10),
//                     Text(
//                       'Full Report',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: 20),
//           DashboardStats(),
//           SizedBox(height: 10),
//           FilledButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => AdminPage()),
//               );
//             },
//             style: FilledButton.styleFrom(
//               backgroundColor: const Color.fromARGB(255, 207, 33, 20),
//               padding: EdgeInsets.all(10),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Icon(Icons.description_outlined, size: 25),
//                 SizedBox(width: 10),
//                 Text(
//                   'Send Announcements',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 18,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//   }
// }
// }
// String activeSection = "events"; // 👈 default view

//  Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
// OutlinedButton(
//   onPressed: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder:
//             (context) => VolunteerDetails(volunteer: volunteer),
//       ),
//     );
//   },
//   style: OutlinedButton.styleFrom(
//     backgroundColor: Colors.red,
//     foregroundColor: Colors.black,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(8),
//     ),
//     // minimumSize: const Size(290, 40),
//   ),
//   child: const Text('View Details'),
// ),
// SizedBox(width: 10),
// OutlinedButton(
//   style: OutlinedButton.styleFrom(
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(8),
//     ),
//   ),
//   onPressed: () {},
//   child: const Icon(Icons.more_vert_outlined),
// ),
// FilledButton(
//   onPressed: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder:
//             (context) => VolunteerDetails(volunteer: volunteer),
//       ),
//     );
//   },
//   style: FilledButton.styleFrom(
//     padding: EdgeInsets.all(8),
//     backgroundColor: Color.fromARGB(255, 219, 42, 42),
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(10),
//     ),
//   ),
//   child: Text(
//     'View details',
//     style: GoogleFonts.poppins(
//       fontWeight: FontWeight.w600,
//       fontSize: 16,
//     ),
//   ),
// ),
//   ],
// ),

// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:scrs/supabase/SupabaseService.dart';
// // import 'package:supabase_flutter/supabase_flutter.dart';

// // class EditProfilePage extends StatefulWidget {
// //   final Map<String, dynamic> volunteer; // Pass current volunteer data

// //   const EditProfilePage({super.key, required this.volunteer});

// //   @override
// //   State<EditProfilePage> createState() => _EditProfilePageState();
// // }

// // class _EditProfilePageState extends State<EditProfilePage> {
// //   final _fullnameController = TextEditingController();
// //   final _emailController = TextEditingController();
// //   final _phoneController = TextEditingController();
// //   final _otherSkillController = TextEditingController();

// //   String? selectedSkill;
// //   File? _selectedImage;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fullnameController.text = widget.volunteer['fullname'] ?? '';
// //     _emailController.text = widget.volunteer['email'] ?? '';
// //     _phoneController.text = widget.volunteer['phonenumber'] ?? '';
// //     selectedSkill = widget.volunteer['skills'];
// //     _otherSkillController.text = widget.volunteer['otherskill'] ?? '';
// //   }

// //   Future<void> pickImage() async {
// //     final pickedFile = await ImagePicker().pickImage(
// //       source: ImageSource.gallery,
// //     );

// //     if (pickedFile != null) {
// //       setState(() {
// //         _selectedImage = File(pickedFile.path);
// //       });
// //     }
// //   }

// //   Future<void> saveProfile() async {
// //     String? imageUrl = widget.volunteer['profile_image'];

// //     if (_selectedImage != null) {
// //       imageUrl = await Supabaseservice().uploadProfileImage(
// //         _selectedImage!,
// //         _emailController.text,
// //       );
// //     }

// //     final chosenSkill = selectedSkill == "Other" ? "Other" : selectedSkill;

// //     // 1️⃣ Update volunteers table
// //     await Supabaseservice().updateVolunteer(
// //       widget.volunteer['id'],
// //       _fullnameController.text,
// //       _emailController.text,
// //       _phoneController.text,
// //       chosenSkill ?? "",
// //       _otherSkillController.text,
// //       imageUrl,
// //     );

// //     // 2️⃣ Update Supabase Auth email if changed
// //     final currentUser = Supabase.instance.client.auth.currentUser;
// //     if (currentUser != null && _emailController.text != currentUser.email) {
// //       await Supabase.instance.client.auth.updateUser(
// //         UserAttributes(email: _emailController.text),
// //       );
// //     }

// //     if (mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Profile updated successfully!")),
// //       );
// //       Navigator.pop(context);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Edit Profile"),
// //         backgroundColor: Colors.red,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(20),
// //         child: Column(
// //           children: [
// //             GestureDetector(
// //               onTap: pickImage,
// //               child: CircleAvatar(
// //                 radius: 60,
// //                 backgroundImage:
// //                     _selectedImage != null
// //                         ? FileImage(_selectedImage!)
// //                         : (widget.volunteer['profile_image'] != null
// //                                 ? NetworkImage(
// //                                   widget.volunteer['profile_image'],
// //                                 )
// //                                 : null)
// //                             as ImageProvider?,
// //                 child:
// //                     _selectedImage == null &&
// //                             (widget.volunteer['profile_image'] == null)
// //                         ? const Icon(Icons.camera_alt, size: 40)
// //                         : null,
// //               ),
// //             ),
// //             const SizedBox(height: 20),

// //             TextField(
// //               controller: _fullnameController,
// //               decoration: const InputDecoration(labelText: "Full Name"),
// //             ),
// //             const SizedBox(height: 10),

// //             TextField(
// //               controller: _emailController,
// //               decoration: const InputDecoration(labelText: "Email"),
// //             ),
// //             const SizedBox(height: 10),

// //             TextField(
// //               controller: _phoneController,
// //               decoration: const InputDecoration(labelText: "Phone Number"),
// //             ),
// //             const SizedBox(height: 10),

// //             DropdownButtonFormField<String>(
// //               value: selectedSkill,
// //               items: const [
// //                 DropdownMenuItem(value: "Medical", child: Text("Medical")),
// //                 DropdownMenuItem(
// //                   value: "Emergency Response",
// //                   child: Text("Emergency Response"),
// //                 ),
// //                 DropdownMenuItem(
// //                   value: "Translation",
// //                   child: Text("Translation"),
// //                 ),
// //                 DropdownMenuItem(
// //                   value: "IT Support",
// //                   child: Text("IT Support"),
// //                 ),
// //                 DropdownMenuItem(value: "Other", child: Text("Other")),
// //               ],
// //               onChanged: (value) {
// //                 setState(() {
// //                   selectedSkill = value;
// //                 });
// //               },
// //               decoration: const InputDecoration(labelText: "Skill"),
// //             ),

// //             if (selectedSkill == "Other") ...[
// //               const SizedBox(height: 10),
// //               TextField(
// //                 controller: _otherSkillController,
// //                 decoration: const InputDecoration(labelText: "Other Skill"),
// //               ),
// //             ],

// //             const SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: saveProfile,
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.red,
// //                 minimumSize: const Size(double.infinity, 50),
// //               ),
// //               child: const Text("Save Changes"),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:scrs/models/models.dart';
// // import 'package:scrs/supabase/SupabaseService.dart';

// // class EditProfilePage extends StatefulWidget {
// //   final Map<String, dynamic> volunteer; // 👈 pass volunteer data

// //   const EditProfilePage({super.key, required this.volunteer});

// //   @override
// //   State<EditProfilePage> createState() => _EditProfilePageState();
// // }

// // class _EditProfilePageState extends State<EditProfilePage> {
// //   late TextEditingController _fullnameController;
// //   late TextEditingController _emailController;
// //   late TextEditingController _phoneNumberController;
// //   late TextEditingController _otherSkillController;

// //   String? selectedSkill;
// //   File? _selectedImage;
// //   String? _existingImageUrl;

// //   @override
// //   void initState() {
// //     super.initState();

// //     // Fill fields with current volunteer data
// //     _fullnameController = TextEditingController(
// //       text: widget.volunteer['fullname'] ?? "",
// //     );
// //     _emailController = TextEditingController(
// //       text: widget.volunteer['email'] ?? "",
// //     );
// //     _phoneNumberController = TextEditingController(
// //       text: widget.volunteer['phonenumber'] ?? "",
// //     );
// //     _otherSkillController = TextEditingController(
// //       text: widget.volunteer['otherskill'] ?? "",
// //     );
// //     selectedSkill = widget.volunteer['skills'];
// //     _existingImageUrl = widget.volunteer['profile_image'];
// //   }

// //   Future<void> pickImage() async {
// //     final pickedFile = await ImagePicker().pickImage(
// //       source: ImageSource.gallery,
// //     );
// //     if (pickedFile != null) {
// //       setState(() {
// //         _selectedImage = File(pickedFile.path);
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: SingleChildScrollView(
// //         child: Center(
// //           child: Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 20),
// //             child: Column(
// //               children: [
// //                 const SizedBox(height: 70),
// //                 Image.asset('Images/Logo.png', height: 100),
// //                 const SizedBox(height: 40),
// //                 Text(
// //                   'Edit Profile',
// //                   style: GoogleFonts.poppins(
// //                     fontWeight: FontWeight.w600,
// //                     fontSize: 25,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 40),

// //                 CustomTextfield(
// //                   label: 'Full Name',
// //                   hint: 'Enter your full name',
// //                   controller: _fullnameController,
// //                 ),
// //                 const SizedBox(height: 20),

// //                 CustomTextfield(
// //                   label: 'Email Address',
// //                   hint: 'Enter your email',
// //                   controller: _emailController,
// //                 ),
// //                 const SizedBox(height: 20),

// //                 CustomTextfield(
// //                   label: 'Phone Number',
// //                   hint: 'Enter your phone number',
// //                   controller: _phoneNumberController,
// //                 ),
// //                 const SizedBox(height: 20),

// //                 // Skills Dropdown
// //                 Align(
// //                   alignment: Alignment.centerLeft,
// //                   child: Text(
// //                     "Choose your skill:",
// //                     style: GoogleFonts.poppins(
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 10),

// //                 DropdownButtonFormField<String>(
// //                   value: selectedSkill,
// //                   items: const [
// //                     DropdownMenuItem(value: "Medical", child: Text("Medical")),
// //                     DropdownMenuItem(
// //                       value: "Emergency Response",
// //                       child: Text("Emergency Response"),
// //                     ),
// //                     DropdownMenuItem(
// //                       value: "Translation",
// //                       child: Text("Translation"),
// //                     ),
// //                     DropdownMenuItem(
// //                       value: "IT Support",
// //                       child: Text("IT Support"),
// //                     ),
// //                     DropdownMenuItem(value: "Other", child: Text("Other")),
// //                   ],
// //                   onChanged: (value) {
// //                     setState(() {
// //                       selectedSkill = value;
// //                     });
// //                   },
// //                   decoration: InputDecoration(
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     contentPadding: const EdgeInsets.symmetric(
// //                       horizontal: 12,
// //                       vertical: 10,
// //                     ),
// //                   ),
// //                 ),

// //                 if (selectedSkill == "Other") ...[
// //                   const SizedBox(height: 20),
// //                   TextField(
// //                     controller: _otherSkillController,
// //                     decoration: InputDecoration(
// //                       labelText: "Please specify your skill",
// //                       border: OutlineInputBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                     ),
// //                   ),
// //                 ],

// //                 const SizedBox(height: 20),
// //                 FilledButton(
// //                   onPressed: pickImage,
// //                   child: const Text('Pick New Profile Image'),
// //                   style: FilledButton.styleFrom(backgroundColor: Colors.red),
// //                 ),
// //                 const SizedBox(height: 20),

// //                 // Show current or newly picked image
// //                 if (_selectedImage != null)
// //                   CircleAvatar(
// //                     radius: 70,
// //                     backgroundImage: FileImage(_selectedImage!),
// //                   )
// //                 else if (_existingImageUrl != null &&
// //                     _existingImageUrl!.isNotEmpty)
// //                   CircleAvatar(
// //                     radius: 70,
// //                     backgroundImage: NetworkImage(_existingImageUrl!),
// //                   ),

// //                 const SizedBox(height: 30),
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: FilledButton(
// //                     onPressed: () async {
// //                       String? imageUrl = _existingImageUrl;

// //                       if (_selectedImage != null) {
// //                         imageUrl = await Supabaseservice().uploadProfileImage(
// //                           _selectedImage!,
// //                           _emailController.text,
// //                         );
// //                       }

// //                       await Supabaseservice().updateVolunteer(
// //                         widget.volunteer['id'],
// //                         _fullnameController.text,
// //                         _emailController.text,
// //                         _phoneNumberController.text,
// //                         selectedSkill ?? "",
// //                         _otherSkillController.text,
// //                         imageUrl,
// //                       );

// //                       if (mounted) Navigator.pop(context, true);
// //                     },
// //                     style: FilledButton.styleFrom(
// //                       padding: const EdgeInsets.symmetric(vertical: 10),
// //                       backgroundColor: const Color.fromARGB(255, 219, 42, 42),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                     ),
// //                     child: Text(
// //                       'Save Changes',
// //                       style: GoogleFonts.poppins(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 40),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EditProfilePage extends StatefulWidget {
//   final String volunteerId;

//   const EditProfilePage({super.key, required this.volunteerId});

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   final _formKey = GlobalKey<FormState>();
//   final _fullnameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _skillsController = TextEditingController();
//   final _otherSkillController = TextEditingController();

//   String? selectedSkill;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVolunteerData();
//   }

//   Future<void> _fetchVolunteerData() async {
//     final supabase = Supabase.instance.client;

//     final response =
//         await supabase
//             .from('Volunteers')
//             .select()
//             .eq('id', widget.volunteerId)
//             .maybeSingle();

//     if (response != null) {
//       setState(() {
//         _fullnameController.text = response['fullname'] ?? '';
//         _emailController.text = response['email'] ?? '';
//         _phoneController.text = response['phone_number'] ?? '';
//         selectedSkill = response['skills'];
//         if (selectedSkill == 'Other') {
//           _otherSkillController.text = response['otherskill'] ?? '';
//         }
//       });
//     }
//   }

//   Future<void> _updateProfile() async {
//     if (!_formKey.currentState!.validate()) return;

//     final supabase = Supabase.instance.client;

//     await supabase
//         .from('Volunteers')
//         .update({
//           'fullname': _fullnameController.text,
//           'email': _emailController.text,
//           'phone_number': _phoneController.text,
//           'skills': selectedSkill,
//           'otherskill':
//               selectedSkill == 'Other' ? _otherSkillController.text : null,
//         })
//         .eq('id', widget.volunteerId);

//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Profile updated successfully")),
//       );
//       Navigator.pop(context); // go back to dashboard
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Profile")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: _fullnameController,
//                   decoration: const InputDecoration(labelText: "Full Name"),
//                   validator:
//                       (value) => value!.isEmpty ? "Enter your full name" : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _emailController,
//                   readOnly: true, // keep email locked like register does
//                   decoration: const InputDecoration(labelText: "Email"),
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: const InputDecoration(labelText: "Phone Number"),
//                 ),
//                 const SizedBox(height: 16),
//                 DropdownButtonFormField<String>(
//                   value: selectedSkill,
//                   decoration: const InputDecoration(labelText: "Skill"),
//                   items: const [
//                     DropdownMenuItem(value: "Medical", child: Text("Medical")),
//                     DropdownMenuItem(
//                       value: "Translation",
//                       child: Text("Translation"),
//                     ),
//                     DropdownMenuItem(
//                       value: "Emergency Response",
//                       child: Text("Emergency Response"),
//                     ),
//                     DropdownMenuItem(
//                       value: "IT Support",
//                       child: Text("IT Support"),
//                     ),
//                     DropdownMenuItem(value: "Other", child: Text("Other")),
//                   ],
//                   onChanged: (value) {
//                     setState(() {
//                       selectedSkill = value;
//                     });
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 if (selectedSkill == "Other")
//                   TextFormField(
//                     controller: _otherSkillController,
//                     decoration: const InputDecoration(
//                       labelText: "Specify Other Skill",
//                     ),
//                   ),
//                 const SizedBox(height: 24),
//                 ElevatedButton(
//                   onPressed: _updateProfile,
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                   child: Text(
//                     "Save Changes",
//                     style: GoogleFonts.poppins(fontSize: 18),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:scrs/models/models.dart'; // for CustomTextfield

// class EditProfilePage extends StatefulWidget {
//   final String volunteerId;

//   const EditProfilePage({super.key, required this.volunteerId});

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   final _formKey = GlobalKey<FormState>();
//   final _fullnameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _otherSkillController = TextEditingController();

//   String? selectedSkill;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVolunteerData();
//   }

//   Future<void> _fetchVolunteerData() async {
//     final supabase = Supabase.instance.client;

//     final response =
//         await supabase
//             .from('Volunteers')
//             .select()
//             .eq('id', widget.volunteerId)
//             .maybeSingle();

//     if (response != null) {
//       setState(() {
//         _fullnameController.text = response['fullname'] ?? '';
//         _emailController.text = response['email'] ?? '';
//         _phoneController.text = response['phone_number'] ?? '';
//         selectedSkill = response['skills'];
//         if (selectedSkill == 'Other') {
//           _otherSkillController.text = response['otherskill'] ?? '';
//         }
//       });
//     }
//   }

//   Future<void> _updateProfile() async {
//     if (!_formKey.currentState!.validate()) return;

//     final supabase = Supabase.instance.client;

//     await supabase
//         .from('Volunteers')
//         .update({
//           'fullname': _fullnameController.text,
//           'email': _emailController.text,
//           'phone_number': _phoneController.text,
//           'skills': selectedSkill,
//           'otherskill':
//               selectedSkill == 'Other' ? _otherSkillController.text : null,
//         })
//         .eq('id', widget.volunteerId);

//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Profile updated successfully")),
//       );
//       Navigator.pop(context);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               children: [
//                 const SizedBox(height: 70),
//                 Image.asset('Images/Logo.png', height: 100),
//                 const SizedBox(height: 40),
//                 Text(
//                   'Edit Profile',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 25,
//                   ),
//                 ),
//                 const SizedBox(height: 40),

//                 Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       CustomTextfield(
//                         label: 'Full Name',
//                         hint: 'Enter your Full name',
//                         controller: _fullnameController,
//                       ),
//                       const SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Email Address',
//                         hint: 'Your email',
//                         controller: _emailController,
//                         // readOnly: true, // keep it same as Register but locked
//                       ),
//                       const SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Phone Number',
//                         hint: 'Enter your phone number',
//                         controller: _phoneController,
//                       ),
//                       const SizedBox(height: 20),

//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           "Choose your skill:",
//                           style: GoogleFonts.poppins(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),

//                       DropdownButtonFormField<String>(
//                         value: selectedSkill,
//                         items: const [
//                           DropdownMenuItem(
//                             value: "Medical",
//                             child: Text("Medical"),
//                           ),
//                           DropdownMenuItem(
//                             value: "Emergency Response",
//                             child: Text("Emergency Response"),
//                           ),
//                           DropdownMenuItem(
//                             value: "Translation",
//                             child: Text("Translation"),
//                           ),
//                           DropdownMenuItem(
//                             value: "IT Support",
//                             child: Text("IT Support"),
//                           ),
//                           DropdownMenuItem(
//                             value: "Other",
//                             child: Text("Other"),
//                           ),
//                         ],
//                         onChanged: (value) {
//                           setState(() {
//                             selectedSkill = value;
//                           });
//                         },
//                         decoration: InputDecoration(
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 10,
//                           ),
//                         ),
//                       ),
//                       if (selectedSkill == "Other") ...[
//                         const SizedBox(height: 20),
//                         TextField(
//                           controller: _otherSkillController,
//                           decoration: InputDecoration(
//                             labelText: "Please specify your skill",
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                         ),
//                       ],
//                       const SizedBox(height: 30),

//                       SizedBox(
//                         width: double.infinity,
//                         child: FilledButton(
//                           onPressed: _updateProfile,
//                           style: FilledButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 10),
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               219,
//                               42,
//                               42,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: Text(
//                             'Save Changes',
//                             style: GoogleFonts.poppins(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VolunteerDetails extends StatefulWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerDetails({super.key, required this.volunteer});

//   @override
//   State<VolunteerDetails> createState() => _VolunteerDetailsState();
// }

// class _VolunteerDetailsState extends State<VolunteerDetails> {
//   final supabase = Supabase.instance.client;

//   int totalEvents = 0;

//   @override
//   void initState() {
//     super.initState();
//     _fetchTotalEvents();
//   }

//   Future<void> _fetchTotalEvents() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('event_id')
//           .eq('volunteer_id', widget.volunteer['id']);

//       setState(() {
//         totalEvents = response.length; // count of joined events
//       });
//     } catch (e) {
//       debugPrint('Error fetching total events: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final v = widget.volunteer;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Volunteer Details'),
//         backgroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               // Top volunteer info card
//               FullVolunteerCard(
//                 name: v['fullname'] ?? 'Unknown',
//                 email: v['email'] ?? 'No email',
//                 phone: v['phone_number'] ?? 'No phone',
//                 location: '', // not in schema
//                 profileimage: '',
//               ),

//               const SizedBox(height: 20),

//               // Skills card
//               Container(
//                 padding: const EdgeInsets.all(30),
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Area Of Experites',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     if (v['skills'] != null &&
//                         v['skills'].toString().isNotEmpty &&
//                         v['skills'] != "Other") ...[
//                       Text(
//                         v['skills'],
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ],
//                     if (v['skills'] == "Other" &&
//                         v['otherskill'] != null &&
//                         v['otherskill'].toString().isNotEmpty) ...[
//                       Text(
//                         v['otherskill'],
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Stats row
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   StatCard(
//                     title: 'Volunteer Id',
//                     stat: v['id']?.toString() ?? 'N/A',
//                     icon: Icons.numbers_rounded,
//                     iconcolor: Colors.red,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       255,
//                       233,
//                       233,
//                     ),
//                   ),
//                   StatCard(
//                     title: 'Total Events',
//                     stat: totalEvents.toString(),
//                     icon: Icons.event_outlined,
//                     iconcolor: Colors.green,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       207,
//                       238,
//                       211,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VolunteerDetails extends StatefulWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerDetails({super.key, required this.volunteer});

//   @override
//   State<VolunteerDetails> createState() => _VolunteerDetailsState();
// }

// class _VolunteerDetailsState extends State<VolunteerDetails> {
//   final supabase = Supabase.instance.client;

//   int totalEvents = 0;

//   @override
//   void initState() {
//     super.initState();
//     _fetchTotalEvents();
//   }

//   Future<void> _fetchTotalEvents() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('event_id')
//           .eq('volunteer_id', widget.volunteer['id']);

//       setState(() {
//         totalEvents = response.length; // count of joined events
//       });
//     } catch (e) {
//       debugPrint('Error fetching total events: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final v = widget.volunteer;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Volunteer Details'),
//         backgroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 // Top volunteer info card
//                 FullVolunteerCard(
//                   name: v['fullname'] ?? 'Unknown',
//                   email: v['email'] ?? 'No email',
//                   phone: v['phone_number'] ?? 'No phone',
//                   location: '', // not in schema
//                   profileimage:
//                       v['profile_image'] ?? '', // <-- Supabase file path
//                 ),

//                 const SizedBox(height: 20),

//                 // Skills card
//                 Container(
//                   padding: const EdgeInsets.all(30),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Area Of Expertise',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       if (v['skills'] != null &&
//                           v['skills'].toString().isNotEmpty &&
//                           v['skills'] != "Other") ...[
//                         Text(
//                           v['skills'],
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                       if (v['skills'] == "Other" &&
//                           v['otherskill'] != null &&
//                           v['otherskill'].toString().isNotEmpty) ...[
//                         Text(
//                           v['otherskill'],
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Stats row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     StatCard(
//                       title: 'Volunteer Id',
//                       stat: v['id']?.toString() ?? 'N/A',
//                       icon: Icons.numbers_rounded,
//                       iconcolor: Colors.red,
//                       iconcontainercolor: const Color.fromARGB(
//                         255,
//                         255,
//                         233,
//                         233,
//                       ),
//                     ),
//                     StatCard(
//                       title: 'Total Events',
//                       stat: totalEvents.toString(),
//                       icon: Icons.event_outlined,
//                       iconcolor: Colors.green,
//                       iconcontainercolor: const Color.fromARGB(
//                         255,
//                         207,
//                         238,
//                         211,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// const SizedBox(height: 20),

// 👇 Personalized welcome
// Text(
//   'Welcome, ${volunteerName ?? "..."}!',
//   style: GoogleFonts.poppins(
//     fontWeight: FontWeight.w600,
//     fontSize: 25,
//   ),
// ),
// const SizedBox(height: 30),

// Example stats
// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     StatCard(
//       title: 'Events Joined',
//       stat: '12',
//       icon: Icons.event_outlined,
//       iconcolor: Colors.red,
//       iconcontainercolor: const Color.fromARGB(
//         255,
//         255,
//         233,
//         233,
//       ),
//     ),
//     StatCard(
//       title: 'Total Hours',
//       stat: '156',
//       icon: Icons.access_time,
//       iconcolor: Colors.green,
//       iconcontainercolor: const Color.fromARGB(
//         255,
//         207,
//         238,
//         211,
//       ),
//     ),
//   ],
// ),
// const SizedBox(height: 30),
// Text(
//   'Upcoming Events',
//   style: GoogleFonts.poppins(
//     fontWeight: FontWeight.w500,
//     fontSize: 22,
//   ),
// ),
// const SizedBox(height: 25),

// EventList(volunteerId: widget.volunteerId),

// class VolunteerList extends StatefulWidget {
//   const VolunteerList({super.key});
//   @override
//   State<VolunteerList> createState() => _VolunteerListState();
// }

// class _VolunteerListState extends State<VolunteerList> {
//   final SupabaseClient _supabase = Supabase.instance.client;
//   Future<List<Map<String, dynamic>>> fetchVolunteers() async {
//     final response = await _supabase.from('Volunteers').select();
//     return List<Map<String, dynamic>>.from(response);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: fetchVolunteers(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasError) {
//           return Center(child: Text("Error: ${snapshot.error}"));
//         }
//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return const Center(child: Text("No volunteers found"));
//         }
//         final volunteers = snapshot.data!;
//         return Column(
//           children:
//               volunteers.map((v) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: VolunteerCard(volunteer: v),
//                 );
//               }).toList(),
//         );
//       },
//     );
//   }
// }

// class VolunteerCard extends StatelessWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerCard({super.key, required this.volunteer});

//   @override
//   Widget build(BuildContext context) {
//     final name = volunteer['fullname'] ?? 'Unknown';
//     final email = volunteer['email'] ?? 'No email';
//     final skills = volunteer['skills'] ?? 'No skills';
//     // final eventscontributed =
//     //     volunteer['events_contributed']?.toString() ?? '0';

//     final joinedEvents = (volunteer['JoinedEvents'] as List?) ?? [];
//     final eventscontributed =
//         joinedEvents.isNotEmpty
//             ? (joinedEvents.first['count']?.toString() ?? '0')
//             : '0';

//     final hourscontributed = volunteer['hours_contributed']?.toString() ?? '0';

//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 name,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 18,
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: Colors.green,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Text(
//                   'active',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),
//           Text(email),
//           const SizedBox(height: 5),
//           Text(skills),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('$eventscontributed events'),
//               Text('$hourscontributed h contributed'),
//             ],
//           ),
//           const SizedBox(height: 10),

//           // Buttons row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               OutlinedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (context) => VolunteerDetails(volunteer: volunteer),
//                     ),
//                   );
//                 },
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.black,

//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   minimumSize: Size(290, 40),
//                 ),

//                 child: Text('View Details'),
//               ),
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadiusGeometry.circular(8),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Icon(Icons.more_vert_outlined),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// Buttons row
// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     Expanded(
//       child: OutlinedButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder:
//                   (context) =>
//                       VolunteerDetails(volunteer: volunteer),
//             ),
//           );
//         },
//         style: OutlinedButton.styleFrom(
//           foregroundColor: Colors.black,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//           // minimumSize: const Size(290, 40),
//         ),
//         child: const Text('View Details'),
//       ),
//     ),
//     SizedBox(width: 10),
//     OutlinedButton(
//       style: OutlinedButton.styleFrom(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       onPressed: () {},
//       child: const Icon(Icons.more_vert_outlined),
//     ),
//   ],
// ),

// Container(
//   padding: const EdgeInsets.all(8),
//   decoration: BoxDecoration(
//     color: Colors.green,
//     borderRadius: BorderRadius.circular(8),
//   ),
//   child: const Text(
//     'active',
//     style: TextStyle(
//       color: Colors.white,
//       fontWeight: FontWeight.w600,
//     ),
//   ),
// ),

// ClipRRect(
//   borderRadius: BorderRadius.circular(8),
//   child: ConstrainedBox(
//     constraints: const BoxConstraints(
//       maxHeight: 200, // ⬅️ set your max height
//     ),
//     child: Image.network(
//       imageUrl!,
//       width: double.infinity,
//       fit: BoxFit.cover, // keeps proportions
//       errorBuilder: (context, error, stackTrace) {
//         return Container(
//           height: 120,
//           color: Colors.grey[300],
//           child: const Icon(Icons.image_not_supported),
//         );
//       },
//     ),
//   ),
// ),

// //
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin _localNotifications =
//       FlutterLocalNotificationsPlugin();

//   Future<void> init() async {
//     // 🔹 Request permission (important for iOS)
//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     debugPrint("🔔 Permission: ${settings.authorizationStatus}");

//     // 🔹 Get FCM token
//     String? token = await _messaging.getToken();
//     debugPrint("📱 Device FCM Token: $token");

//     // 🔹 Subscribe all users to "allUsers" topic
//     await _messaging.subscribeToTopic("allUsers");

//     // 🔹 Init local notifications
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const iosSettings = DarwinInitializationSettings();
//     const initSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );

//     await _localNotifications.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (response) {
//         debugPrint("📲 Notification tapped: ${response.payload}");
//       },
//     );

//     // 🔹 Foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       if (message.notification != null) {
//         debugPrint(
//           "🔔 Foreground: ${message.notification?.title} - ${message.notification?.body}",
//         );
//         _showNotification(message.notification!.title, message.notification!.body);
//       }
//     });

//     // 🔹 When user taps a notification (app opened from background)
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       debugPrint("📲 Notification tapped: ${message.notification?.title}");
//     });
//   }

//   // Show local notification
//   void _showNotification(String? title, String? body) async {
//     const androidDetails = AndroidNotificationDetails(
//       'default_channel', // channel id
//       'General Notifications', // channel name
//       importance: Importance.high,
//       priority: Priority.high,
//     );

//     const details = NotificationDetails(android: androidDetails);

//     await _localNotifications.show(
//       0, // notification id
//       title ?? "No Title",
//       body ?? "No Body",
//       details,
//     );
//   }
// }

// // To access context inside service
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Row(
//                 children: [
//                   Image.asset('Images/Logo.png', height: 50),

//                   SizedBox(width: 5),
//                   Text(
//                     'SRCS Admin',
//                     style: GoogleFonts.poppins(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Spacer(),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => EventList(volunteerId: ''),
//                         ),
//                       );
//                     },
//                     child: Icon(Icons.notifications_outlined, size: 30),
//                   ),
//                   SizedBox(width: 10),
//                   GestureDetector(
//                     onTap: () async {
//                       final supabase = Supabase.instance.client;

//                       // 1. Sign out the user
//                       await supabase.auth.signOut();

//                       // 2. Navigate to LoginPage (replace stack so no blank screen)
//                       Navigator.pushAndRemoveUntil(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const Loginpage(),
//                         ),
//                         (route) => false,
//                       );
//                     },
//                     child: Text(
//                       'Logout',
//                       style: GoogleFonts.poppins(
//                         fontSize: 19,
//                         fontWeight: FontWeight.w300,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceAround,
//   children: [
//     StatCard(
//       title: 'Total Events',
//       stat: totalEvents.toString(),
//       icon: Icons.people_outline,
//       iconcolor: Colors.red,
//       iconcontainercolor: Color.fromARGB(255, 255, 233, 233),
//     ),

//     StatCard(
//       title: 'Total Volunteers',
//       stat: totalVolunteers.toString(),
//       icon: Icons.event_outlined,
//       iconcolor: Colors.green,
//       iconcontainercolor: Color.fromARGB(255, 207, 238, 211),
//     ),
//   ],
// ),

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class Eventprogress extends StatelessWidget {
//   Eventprogress({super.key});

//   // Example events data
//   final List<Map<String, dynamic>> events = [
//     {"title": "Emergency Training", "done": 20, "total": 20},
//     {"title": "Blood Donation", "done": 15, "total": 20},
//     {"title": "Health Workshop", "done": 12, "total": 15},
//     {"title": "Disaster Relief", "done": 25, "total": 30},
//     {"title": "Community Outreach", "done": 18, "total": 25},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Event Participation",
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 18,
//               ),
//             ),
//             const SizedBox(height: 16),

//             // Loop through events
//             Column(
//               children:
//                   events.map((event) {
//                     final int done = event["done"] as int;
//                     final int total = event["total"] as int;
//                     final double progress = done / total;

//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Title and numbers
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 event["title"].toString(),
//                                 style: GoogleFonts.poppins(fontSize: 14),
//                               ),
//                               Text(
//                                 "$done/$total",
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 6),
//                           // Progress bar
//                           LinearProgressIndicator(
//                             value: progress,
//                             color: Colors.red,
//                             backgroundColor: Colors.grey.shade300,
//                             minHeight: 8,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                         ],
//                       ),
//                     );
//                   }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//

// GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   // MaterialPageRoute(
//                   //   builder:
//                   //       (context) => EditProfilePage(
//                   //         volunteerId: widget.volunteerId,
//                   //       ),
//                   MaterialPageRoute(
//                     builder:
//                         (context) =>
//                             VolunteerProfile(volunteerId: widget.volunteerId),
//                   ),
//                 );
//               },
//               child: Text(
//                 'Edit Profile',
//                 style: GoogleFonts.poppins(
//                   fontSize: 19,
//                   fontWeight: FontWeight.w300,
//                 ),
//               ),
//             ),

// Future<void> _fetchVolunteerName() async {
//   final supabase = Supabase.instance.client;

//   final response =
//       await supabase
//           .from('Volunteers')
//           .select('fullname')
//           .eq('id', widget.volunteerId)
//           .maybeSingle();

//   setState(() {
//     volunteerName = response?['fullname'] ?? "Volunteer";
//   });
// }

// _fetchVolunteerName();

// class EventCard extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String? volunteerId;
//   final bool isAdmin;

//   const EventCard({
//     super.key,
//     required this.event,
//     this.volunteerId,
//     this.isAdmin = false,
//   });

//   @override
//   State<EventCard> createState() => _EventCardState();
// }

// class _EventCardState extends State<EventCard> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   int joinedCount = 0;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadJoinData();
//   }

//   Future<void> loadJoinData() async {
//     try {
//       // count how many joined
//       final joinedResponse = await supabase
//           .from('JoinedEvents')
//           .select('volunteer_id')
//           .eq('event_id', widget.event['id']);

//       joinedCount = joinedResponse.length;

//       // check if current volunteer joined
//       if (!widget.isAdmin && widget.volunteerId != null) {
//         final check =
//             await supabase
//                 .from('JoinedEvents')
//                 .select()
//                 .eq('event_id', widget.event['id'])
//                 .eq('volunteer_id', widget.volunteerId!)
//                 .maybeSingle();

//         isJoined = check != null;
//       }

//       setState(() => loading = false);
//     } catch (e) {
//       print("Error loading join data: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent() async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });
//       setState(() {
//         isJoined = true;
//         joinedCount += 1;
//       });
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error joining event: $e")));
//     }
//   }

//   Future<void> leaveEvent() async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId as Object);
//       setState(() {
//         isJoined = false;
//         joinedCount -= 1;
//       });
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You left this event.")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error leaving event: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final event = widget.event;
//     final title = event['Title'] ?? 'No Title';
//     final location = event['Location'] ?? 'Unknown';
//     final date = event['Date'] ?? '';
//     final time = event['Time'] ?? '';
//     final imageUrl = event['Event_image'];

//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (imageUrl != null && imageUrl.isNotEmpty)
//             ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(12),
//               ),
//               child: Image.network(
//                 imageUrl,
//                 width: double.infinity,
//                 height: 180,
//                 fit: BoxFit.cover,
//                 errorBuilder:
//                     (context, error, stack) => Container(
//                       height: 180,
//                       color: Colors.grey.shade300,
//                       child: const Icon(Icons.image_not_supported),
//                     ),
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: GoogleFonts.poppins(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.access_time_outlined,
//                       color: Colors.grey,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 5),
//                     Text(
//                       "$date at $time",
//                       style: GoogleFonts.poppins(fontSize: 15),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.location_on_outlined,
//                       color: Colors.grey,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 5),
//                     Flexible(
//                       child: Text(
//                         location,
//                         style: GoogleFonts.poppins(fontSize: 15),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.people_outline_outlined,
//                       color: Colors.grey,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 5),
//                     Text(
//                       '$joinedCount Joined',
//                       style: GoogleFonts.poppins(fontSize: 15),
//                     ),
//                     const Spacer(),
//                     if (loading)
//                       const SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(strokeWidth: 2),
//                       )
//                     else if (widget.isAdmin)
//                       FilledButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => EditEvent(event: event),
//                             ),
//                           );
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: const Color.fromARGB(
//                             255,
//                             219,
//                             42,
//                             42,
//                           ),
//                         ),
//                         child: const Text("Manage"),
//                       )
//                     else
//                       FilledButton(
//                         onPressed: () => isJoined ? leaveEvent() : joinEvent(),
//                         style: FilledButton.styleFrom(
//                           backgroundColor:
//                               isJoined
//                                   ? Colors.grey
//                                   : const Color.fromARGB(255, 219, 42, 42),
//                         ),
//                         child: Text(isJoined ? "Leave" : "Join"),
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:scrs/Screens/Eventdetails.dart'; // ✅ Import the merged page
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventCard extends StatelessWidget {
//   final String title;
//   final String location;
//   final String date;
//   final String time;
//   final String volunteercount;
//   final String imageUrl;
//   final Map<String, dynamic> event;
//   final String volunteerId;
//   final bool isAdmin; // ✅ differentiate user type

//   const EventCard({
//     super.key,
//     required this.title,
//     required this.location,
//     required this.date,
//     required this.time,
//     required this.volunteercount,
//     required this.imageUrl,
//     required this.event,
//     required this.volunteerId,
//     this.isAdmin = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 360,
//       height: 180,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.15),
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // ✅ Event Image
//           ClipRRect(
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(12),
//               bottomLeft: Radius.circular(12),
//             ),
//             child: Image.network(
//               imageUrl.isNotEmpty
//                   ? imageUrl
//                   : 'https://via.placeholder.com/120x180?text=Event',
//               width: 120,
//               height: 180,
//               fit: BoxFit.cover,
//             ),
//           ),

//           // ✅ Right Side Info
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Title
//                   Text(
//                     title,
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 17,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 8),

//                   // Date and Time
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.calendar_today,
//                         color: Colors.black54,
//                         size: 18,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(date, style: GoogleFonts.poppins(fontSize: 14)),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.access_time,
//                         color: Colors.black54,
//                         size: 18,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(time, style: GoogleFonts.poppins(fontSize: 14)),
//                     ],
//                   ),
//                   const SizedBox(height: 4),

//                   // Location
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.location_on_outlined,
//                         color: Colors.black54,
//                         size: 18,
//                       ),
//                       const SizedBox(width: 6),
//                       Expanded(
//                         child: Text(
//                           location,
//                           style: GoogleFonts.poppins(fontSize: 14),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const Spacer(),

//                   // ✅ Volunteers Needed + Button
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Volunteers: $volunteercount",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black87,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       FilledButton(
//                         style: FilledButton.styleFrom(
//                           backgroundColor: const Color.fromARGB(
//                             255,
//                             219,
//                             42,
//                             42,
//                           ),
//                           minimumSize: const Size(90, 36),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder:
//                                   (_) => Eventdetails(
//                                     event: event,
//                                     volunteerId: volunteerId,
//                                     isAdmin: isAdmin,
//                                   ),
//                             ),
//                           );
//                         },
//                         child: Text(
//                           "View",
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Eventdetails.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventCard extends StatelessWidget {
//   final String title;
//   final String location;
//   final String date;
//   final String time;
//   final String volunteercount;
//   // final Widget route;
//   final String? imageUrl; // ✅ new

//   const EventCard({
//     super.key,
//     required this.title,
//     required this.location,
//     required this.date,
//     required this.time,
//     required this.volunteercount,
//     // required this.route,
//     this.imageUrl, // ✅ new
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // height: 290, // ⬆️ increased height to fit image
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ✅ Image at top
//           if (imageUrl != null && imageUrl!.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 imageUrl!,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     height: 120,
//                     color: Colors.grey[300],
//                     child: const Icon(Icons.image_not_supported),
//                   );
//                 },
//               ),
//             ),

//           const SizedBox(height: 10),

//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),

//           Row(
//             children: [
//               const Icon(Icons.access_time_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text(date, style: GoogleFonts.poppins(fontSize: 15)),
//               Text(' at $time', style: GoogleFonts.poppins(fontSize: 15)),
//             ],
//           ),
//           const SizedBox(height: 6),

//           Row(
//             children: [
//               const Icon(Icons.location_on_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Flexible(
//                 child: Text(location, style: GoogleFonts.poppins(fontSize: 15)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               const Icon(Icons.people_outline_outlined, color: Colors.grey),
//               SizedBox(width: 5),
//               Text(
//                 '$volunteercount Volunteers ',
//                 style: GoogleFonts.poppins(fontSize: 15),
//               ),
//               Spacer(),
//               FilledButton(
//                 onPressed: () {
//                   // Navigator.push(
//                   //   context,
//                   //   MaterialPageRoute(builder: (context) => route),
//                   // );
//                   final supabase = Supabase.instance.client;
//     final user = supabase.auth.currentUser;

//     if (user == null) return;

//     final isAdmin = user.email == 'admin@gmail.com'; // 👈 your admin email

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => Eventdetails(
//           event: event, // 👈 pass full event map
//           volunteerId: user.id,
//           isAdmin: isAdmin,
//         ),
//       ),
//     );
//                 },
//                 style: FilledButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: Text(
//                   'View Details',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class EventCard extends StatelessWidget {
//   final Map<String, dynamic> event; // ✅ Whole event map

//   const EventCard({super.key, required this.event});

//   @override
//   Widget build(BuildContext context) {
//     final title = event['Title'] ?? 'No Title';
//     final location = event['Location'] ?? 'Unknown';
//     final date = event['Date'] ?? '';
//     final time = event['Time'] ?? '';
//     final volunteercount = event['Volunteers_needed']?.toString() ?? '0';
//     final imageUrl = event['Event_image'];

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ✅ Show event image
//           if (imageUrl != null && imageUrl.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 imageUrl,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder:
//                     (context, error, stackTrace) => Container(
//                       height: 120,
//                       color: Colors.grey[300],
//                       child: const Icon(Icons.image_not_supported),
//                     ),
//               ),
//             ),
//           const SizedBox(height: 10),

//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),

//           Row(
//             children: [
//               const Icon(Icons.access_time_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text('$date at $time', style: GoogleFonts.poppins(fontSize: 15)),
//             ],
//           ),
//           const SizedBox(height: 6),

//           Row(
//             children: [
//               const Icon(Icons.location_on_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Flexible(
//                 child: Text(location, style: GoogleFonts.poppins(fontSize: 15)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               const Icon(Icons.people_outline_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text(
//                 '$volunteercount Volunteers',
//                 style: GoogleFonts.poppins(fontSize: 15),
//               ),
//               const Spacer(),
//               FilledButton(
//                 // onPressed: () {
//                 //   final supabase = Supabase.instance.client;
//                 //   final user = supabase.auth.currentUser;

//                 //   if (user == null) return;

//                 //   final isAdmin =
//                 //       user.email == 'admin@gmail.com'; // 👈 set admin email

//                 //   Navigator.push(
//                 //     context,
//                 //     MaterialPageRoute(
//                 //       builder:
//                 //           (context) => Eventdetails(
//                 //             event: event, // ✅ pass full event map directly
//                 //             volunteerId: user.id,
//                 //             isAdmin: isAdmin,
//                 //           ),
//                 //     ),
//                 //   );
//                 // },
//                 onPressed: () {
//                   final supabase = Supabase.instance.client;
//                   final user = supabase.auth.currentUser;

//                   final bool isAdmin =
//                       widget.isAdmin || (user?.email == 'admin@gmail.com');

//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (context) => Eventdetails(
//                             event: event,
//                             volunteerId: widget.volunteerId ?? user?.id ?? '',
//                             isAdmin: isAdmin,
//                           ),
//                     ),
//                   );
//                 },
//                 style: FilledButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: Text(
//                   'View Details',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//this is the one below
// class EventCard extends StatelessWidget {
//   final Map<String, dynamic> event;
//   final String? volunteerId;
//   final bool isAdmin;

//   const EventCard({
//     super.key,
//     required this.event,
//     this.volunteerId,
//     this.isAdmin = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final title = event['Title'] ?? 'No Title';
//     final location = event['Location'] ?? 'Unknown';
//     final date = event['Date'] ?? '';
//     final time = event['Time'] ?? '';
//     final volunteercount = event['Volunteers_needed']?.toString() ?? '0';
//     final imageUrl = event['Event_image'];

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (imageUrl != null && imageUrl.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 imageUrl,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     height: 120,
//                     color: Colors.grey[300],
//                     child: const Icon(Icons.image_not_supported),
//                   );
//                 },
//               ),
//             ),
//           const SizedBox(height: 10),

//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),

//           Row(
//             children: [
//               const Icon(Icons.access_time_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text('$date at $time', style: GoogleFonts.poppins(fontSize: 15)),
//             ],
//           ),
//           const SizedBox(height: 6),

//           Row(
//             children: [
//               const Icon(Icons.location_on_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Flexible(
//                 child: Text(location, style: GoogleFonts.poppins(fontSize: 15)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               const Icon(Icons.people_outline_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text(
//                 '$volunteercount Volunteers',
//                 style: GoogleFonts.poppins(fontSize: 15),
//               ),
//               const Spacer(),
//               FilledButton(
//                 onPressed: () {
//                   final supabase = Supabase.instance.client;
//                   final user = supabase.auth.currentUser;

//                   final bool userIsAdmin =
//                       isAdmin || (user?.email == 'admin@gmail.com');

//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (context) => Eventdetails(
//                             event: event,
//                             volunteerId: volunteerId ?? user?.id ?? '',
//                             // isAdmin: userIsAdmin,
//                           ),
//                     ),
//                   );
//                 },
//                 style: FilledButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: Text(
//                   'View Details',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:scrs/Screens/Admin/ViewEventDetails.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventCard extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final bool isAdmin;
//   final String volunteerId;

//   const EventCard({
//     super.key,
//     required this.event,
//     this.isAdmin = false,
//     this.volunteerId = '',
//   });

//   @override
//   State<EventCard> createState() => _EventCardState();
// }

// class _EventCardState extends State<EventCard> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;

//   @override
//   void initState() {
//     super.initState();
//     if (!widget.isAdmin) _checkIfJoined();
//   }

//   Future<void> _checkIfJoined() async {
//     final response = await supabase
//         .from('EventParticipants')
//         .select()
//         .eq('event_id', widget.event['id'])
//         .eq('volunteer_id', widget.volunteerId);

//     if (response.isNotEmpty) {
//       setState(() => isJoined = true);
//     }
//   }

//   Future<void> _toggleJoinLeave() async {
//     if (isJoined) {
//       await supabase
//           .from('EventParticipants')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);
//       setState(() => isJoined = false);
//     } else {
//       await supabase.from('EventParticipants').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });
//       setState(() => isJoined = true);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final title = widget.event['Title'] ?? '';
//     final location = widget.event['Location'] ?? '';
//     final date = widget.event['Date'] ?? '';
//     final time = widget.event['Time'] ?? '';
//     final imageUrl = widget.event['Event_image'] ?? '';

//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       elevation: 3,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (imageUrl.isNotEmpty)
//             ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(12),
//               ),
//               child: Image.network(
//                 imageUrl,
//                 height: 180,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: GoogleFonts.poppins(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text('📍 $location', style: GoogleFonts.poppins(fontSize: 14)),
//                 const SizedBox(height: 4),
//                 Text(
//                   '📅 $date | 🕒 $time',
//                   style: GoogleFonts.poppins(fontSize: 13),
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor:
//                             widget.isAdmin
//                                 ? Colors.blueAccent
//                                 : (isJoined ? Colors.grey : Colors.red),
//                       ),
//                       onPressed:
//                           widget.isAdmin
//                               ? () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder:
//                                         (context) =>
//                                             EditEvent(event: widget.event),
//                                   ),
//                                 );
//                               }
//                               : _toggleJoinLeave,
//                       child: Text(
//                         widget.isAdmin
//                             ? 'Edit'
//                             : (isJoined ? 'Leave Event' : 'Join Event'),
//                         style: GoogleFonts.poppins(color: Colors.white),
//                       ),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.info_outline),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder:
//                                 (context) =>
//                                     ViewEventDetails(event: widget.event),
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     Text(
//       'Profile',
//       style: GoogleFonts.poppins(
//         fontWeight: FontWeight.w600,
//         fontSize: 20,
//       ),
//     ),
//     FilledButton(
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => EditProfilePage(
//                   volunteer: v,
//                   volunteerId: widget.volunteerId,
//                 ),
//           ),
//         ).then(
//           (_) => _fetchVolunteerData(),
//         ); // refresh after edit
//       },
//       style: FilledButton.styleFrom(
//         backgroundColor: const Color.fromARGB(255, 207, 33, 20),
//         padding: EdgeInsets.all(10),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(Icons.edit, size: 25),
//           SizedBox(width: 10),
//           Text(
//             'Edit',
//             style: GoogleFonts.poppins(
//               fontWeight: FontWeight.w600,
//               fontSize: 17,
//             ),
//           ),
//         ],
//       ),
//     ),
//   ],
// ),

// appBar: AppBar(
//   title: const Text("My Profile"),
//   backgroundColor: Colors.white,
//   actions: [
//     IconButton(
//       icon: const Icon(Icons.edit, color: Colors.black87),
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => EditProfilePage(
//                   volunteer: v,
//                   volunteerId: widget.volunteerId,
//                 ),
//           ),
//         ).then((_) => _fetchVolunteerData()); // refresh after edit
//       },
//     ),
//   ],
// ),

// appBar: AppBar(
//   title: const Text("My Profile"),
//   backgroundColor: Colors.white,
//   actions: [
//     IconButton(
//       icon: const Icon(Icons.edit, color: Colors.black87),
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => EditProfilePage(
//                   volunteer: v,
//                   volunteerId: widget.volunteerId,
//                 ),
//           ),
//         ).then((_) => _fetchVolunteerData()); // refresh after edit
//       },
//     ),
//   ],
// ),

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VolunteerDetails extends StatefulWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerDetails({super.key, required this.volunteer});

//   @override
//   State<VolunteerDetails> createState() => _VolunteerDetailsState();
// }

// class _VolunteerDetailsState extends State<VolunteerDetails> {
//   final supabase = Supabase.instance.client;

//   int totalEvents = 0;
//   List<Map<String, dynamic>> joinedEvents = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchJoinedEvents();
//   }

//   Future<void> _fetchJoinedEvents() async {
//     try {
//       // Step 1: Get all joined event IDs for this volunteer
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('event_id')
//           .eq('volunteer_id', widget.volunteer['id']);

//       final eventIds = response.map((e) => e['event_id']).toList();

//       // Step 2: Fetch details of those events
//       if (eventIds.isNotEmpty) {
//         final eventsResponse = await supabase
//             .from('Events')
//             .select('id, Title, Date, Location')
//             .inFilter('id', eventIds);

//         setState(() {
//           totalEvents = eventsResponse.length;
//           joinedEvents = List<Map<String, dynamic>>.from(eventsResponse);
//         });
//       }
//     } catch (e) {
//       debugPrint('Error fetching joined events: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final v = widget.volunteer;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Volunteer Details'),
//         backgroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 // Top volunteer info card
//                 FullVolunteerCard(
//                   name: v['fullname'] ?? 'Unknown',
//                   email: v['email'] ?? 'No email',
//                   phone: v['phone_number'] ?? 'No phone',
//                   profileimage: v['profile_image'] ?? '',
//                 ),

//                 const SizedBox(height: 20),

//                 // Skills card
//                 Container(
//                   padding: const EdgeInsets.all(30),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Area Of Expertise',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       if (v['skills'] != null &&
//                           v['skills'].toString().isNotEmpty &&
//                           v['skills'] != "Other") ...[
//                         Text(
//                           v['skills'],
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                       if (v['skills'] == "Other" &&
//                           v['otherskill'] != null &&
//                           v['otherskill'].toString().isNotEmpty) ...[
//                         Text(
//                           v['otherskill'],
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Stats row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     StatCard(
//                       title: 'Volunteer Id',
//                       stat: v['id']?.toString() ?? 'N/A',
//                       icon: Icons.numbers_rounded,
//                       iconcolor: Colors.red,
//                       iconcontainercolor: const Color.fromARGB(
//                         255,
//                         255,
//                         233,
//                         233,
//                       ),
//                     ),
//                     StatCard(
//                       title: 'Total Events',
//                       stat: totalEvents.toString(),
//                       icon: Icons.event_outlined,
//                       iconcolor: Colors.green,
//                       iconcontainercolor: const Color.fromARGB(
//                         255,
//                         207,
//                         238,
//                         211,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 // Mini list of joined events
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Joined Events",
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       if (joinedEvents.isEmpty)
//                         Text(
//                           "No events joined yet.",
//                           style: GoogleFonts.poppins(fontSize: 16),
//                         )
//                       else
//                         Column(
//                           children:
//                               joinedEvents.map((event) {
//                                 return ListTile(
//                                   leading: const Icon(
//                                     Icons.event_available,
//                                     color: Colors.blue,
//                                   ),
//                                   title: Text(
//                                     event['Title'] ?? "Untitled Event",
//                                     style: GoogleFonts.poppins(
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   subtitle: Text(
//                                     "${event['Date'] ?? 'No date'} • ${event['Location'] ?? 'No location'}",
//                                     style: GoogleFonts.poppins(fontSize: 14),
//                                   ),
//                                 );
//                               }).toList(),
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/CreateTaskpage.dart';
// import 'package:scrs/Screens/Volunteers/Eventdetailspage.dart';
// import 'package:scrs/Screens/Admin/ViewEventDetails.dart';
// import 'package:scrs/SendAnnouncment.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventList extends StatefulWidget {
//   final String? volunteerId;
//   final bool isAdmin;

//   const EventList({super.key, this.volunteerId, this.isAdmin = false});

//   @override
//   State<EventList> createState() => _EventListState();
// }

// class _EventListState extends State<EventList> {
//   String? volunteerName;
//   final SupabaseClient _supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> events = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchEvents();
//   }

//   Future<void> fetchEvents() async {
//     final response = await _supabase.from('Events').select();
//     setState(() {
//       events = List<Map<String, dynamic>>.from(response);
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Text(
//         //   'Welcome, ${volunteerName ?? "..."}!',
//         //   style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 25),
//         // ),
//         // SizedBox(height: 30),
//         // Text(
//         //   'Upcoming Events',
//         //   style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 22),
//         // ),
//         // SizedBox(height: 25),
//         Column(
//           children:
//               events.map((event) {
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),

//                   // child: EventCard(
//                   //   title: event['Title'] ?? '',
//                   //   location: event['Location'] ?? '',
//                   //   date: event['Date'] ?? '',
//                   //   time: event['Time'] ?? '',
//                   //   volunteercount:
//                   //       (event['Volunteers_needed'] ?? '0').toString(),
//                   //   // route: Eventdetails(
//                   //   //   event: event,
//                   //   //   volunteerId: widget.volunteerId,
//                   //   // ),
//                   //   imageUrl: event['Event_image'], // ✅ add this
//                   // ),
//                   // child: EventCard(event: event),
//                   child: EventCard(
//                     event: event,
//                     volunteerId: widget.volunteerId,
//                     isAdmin: widget.isAdmin,
//                   ),
//                 );
//               }).toList(),
//         ),
//       ],
//     );
//   }
// }

// class AdminEventList extends StatefulWidget {
//   const AdminEventList({super.key});

//   @override
//   _AdminEventListState createState() => _AdminEventListState();
// }

// class _AdminEventListState extends State<AdminEventList> {
//   final SupabaseClient _supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> events = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchEvents();
//   }

//   Future<void> fetchEvents() async {
//     final response = await _supabase.from('Events').select();
//     setState(() {
//       events = List<Map<String, dynamic>>.from(response);
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     return Container(
//       padding: EdgeInsets.all(8),
//       child: Column(
//         children: [
//           Column(
//             children:
//                 events.map((event) {
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: EventCard(
//                       title: event['Title'] ?? '',
//                       location: event['Location'] ?? '',
//                       date: event['Date'] ?? '',
//                       time: event['Time'] ?? '',
//                       volunteercount:
//                           (event['Volunteers_needed'] ?? '0').toString(),
//                       route: ViewEventDetails(
//                         event: event,
//                       ), // ✅ pass event here
//                       imageUrl: event['Event_image'], // ✅ add this
//                     ),
//                   );
//                 }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatelessWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//   });

//   Future<void> joinEvent(BuildContext context) async {
//     final supabase = Supabase.instance.client;

//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': event['id'],
//         'volunteer_id': volunteerId,
//       });

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.date_range_outlined,
//                           color: Colors.black54,
//                           size: 25,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           event['Date'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 20),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.access_time_rounded,
//                           color: Colors.black54,
//                           size: 25,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           event['Time'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 20),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.location_on_outlined,
//                           color: Colors.black54,
//                           size: 25,
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             event['Location'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 20),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     FilledButton(
//                       onPressed: () => joinEvent(context),
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.all(10),
//                         backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                         minimumSize: const Size(350, 40),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         'Join Event',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 height: 300,
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Description',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 40),
//                     Text(
//                       event['Description'] ?? 'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     checkIfJoined();
//   }

//   Future<void> checkIfJoined() async {
//     try {
//       final response =
//           await supabase
//               .from('JoinedEvents')
//               .select()
//               .eq('event_id', widget.event['id'])
//               .eq('volunteer_id', widget.volunteerId)
//               .maybeSingle();

//       setState(() {
//         isJoined = response != null;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error checking joined status: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent(BuildContext context) async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => isJoined = true);

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   Future<void> leaveEvent(BuildContext context) async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => isJoined = false);

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You left this event.")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       widget.event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.date_range_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Date'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.access_time_rounded,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Time'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.location_on_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             widget.event['Location'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     FilledButton(
//                       onPressed:
//                           () =>
//                               isJoined
//                                   ? leaveEvent(context)
//                                   : joinEvent(context),
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.all(10),
//                         backgroundColor:
//                             isJoined
//                                 ? Colors.grey
//                                 : const Color.fromARGB(255, 219, 42, 42),
//                         minimumSize: const Size(350, 40),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         isJoined ? 'Leave Event' : 'Join Event',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Description',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       widget.event['Description'] ??
//                           'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> with RouteAware {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     checkIfJoined();
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     // Subscribe to navigation changes
//     ModalRoute.of(context)?.observer?.subscribe(this, ModalRoute.of(context)!);
//   }

//   @override
//   void dispose() {
//     // Unsubscribe when leaving the screen
//     ModalRoute.of(context)?.observer?.unsubscribe(this);
//     super.dispose();
//   }

//   @override
//   void didPopNext() {
//     // When coming back to this screen, recheck the join status
//     checkIfJoined();
//   }

//   Future<void> checkIfJoined() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId)
//           .maybeSingle();

//       setState(() {
//         isJoined = response != null;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error checking joined status: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent(BuildContext context) async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => isJoined = true);

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("You joined this event!")),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   Future<void> leaveEvent(BuildContext context) async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => isJoined = false);

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("You left this event.")),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       widget.event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(Icons.date_range_outlined, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Text(widget.event['Date'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18)),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(Icons.access_time_rounded, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Text(widget.event['Time'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18)),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(Icons.location_on_outlined, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(widget.event['Location'] ?? '',
//                               style: GoogleFonts.poppins(fontSize: 18)),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     FilledButton(
//                       onPressed: () => isJoined
//                           ? leaveEvent(context)
//                           : joinEvent(context),
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.all(10),
//                         backgroundColor: isJoined
//                             ? Colors.grey
//                             : const Color.fromARGB(255, 219, 42, 42),
//                         minimumSize: const Size(350, 40),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         isJoined ? 'Leave Event' : 'Join Event',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Description',
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600, fontSize: 18)),
//                     const SizedBox(height: 20),
//                     Text(
//                       widget.event['Description'] ?? 'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     checkIfJoined();
//   }

//   Future<void> checkIfJoined() async {
//     try {
//       final response =
//           await supabase
//               .from('JoinedEvents')
//               .select()
//               .eq('event_id', widget.event['id'])
//               .eq('volunteer_id', widget.volunteerId)
//               .maybeSingle();

//       setState(() {
//         isJoined = response != null;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error checking joined status: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent(BuildContext context) async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => isJoined = true);

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   Future<void> leaveEvent(BuildContext context) async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => isJoined = false);

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You left this event.")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       widget.event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.date_range_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Date'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.access_time_rounded,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Time'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.location_on_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             widget.event['Location'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     FilledButton(
//                       onPressed:
//                           () =>
//                               isJoined
//                                   ? leaveEvent(context)
//                                   : joinEvent(context),
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.all(10),
//                         backgroundColor:
//                             isJoined
//                                 ? Colors.grey
//                                 : const Color.fromARGB(255, 219, 42, 42),
//                         minimumSize: const Size(350, 40),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         isJoined ? 'Leave Event' : 'Join Event',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Description',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       widget.event['Description'] ??
//                           'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;
//   final bool isAdmin; // ✅ added

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//     required this.isAdmin, // ✅ added
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     if (!widget.isAdmin) {
//       // ✅ only check join status for volunteers
//       checkIfJoined();
//     } else {
//       loading = false;
//     }
//   }

//   Future<void> checkIfJoined() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId)
//           .maybeSingle();

//       setState(() {
//         isJoined = response != null;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error checking joined status: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent(BuildContext context) async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => isJoined = true);

//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   Future<void> leaveEvent(BuildContext context) async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => isJoined = false);

//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("You left this event.")));
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       widget.event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(Icons.date_range_outlined, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Text(widget.event['Date'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18)),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(Icons.access_time_rounded, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Text(widget.event['Time'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18)),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(Icons.location_on_outlined, color: Colors.black54),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             widget.event['Location'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),

//                     // ✅ Different button for Admin vs Volunteer
//                     widget.isAdmin
//                         ? FilledButton(
//                             onPressed: () {
//                               // Navigate to Edit Event Page (Admin feature)
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => EditEvent(event: widget.event),
//                                 ),
//                               );
//                             },
//                             style: FilledButton.styleFrom(
//                               backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                               minimumSize: const Size(350, 40),
//                             ),
//                             child: Text(
//                               "Manage Event",
//                               style: GoogleFonts.poppins(
//                                   fontWeight: FontWeight.w700, fontSize: 16),
//                             ),
//                           )
//                         : FilledButton(
//                             onPressed: () =>
//                                 isJoined ? leaveEvent(context) : joinEvent(context),
//                             style: FilledButton.styleFrom(
//                               backgroundColor: isJoined
//                                   ? Colors.grey
//                                   : const Color.fromARGB(255, 219, 42, 42),
//                               minimumSize: const Size(350, 40),
//                             ),
//                             child: Text(
//                               isJoined ? 'Leave Event' : 'Join Event',
//                               style: GoogleFonts.poppins(
//                                   fontWeight: FontWeight.w700, fontSize: 16),
//                             ),
//                           ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Description',
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600, fontSize: 18)),
//                     const SizedBox(height: 20),
//                     Text(
//                       widget.event['Description'] ?? 'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final String volunteerId;
//   final bool isAdmin;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     required this.volunteerId,
//     required this.isAdmin,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool isJoined = false;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     if (!widget.isAdmin) {
//       checkIfJoined();
//     } else {
//       loading = false;
//     }
//   }

//   Future<void> checkIfJoined() async {
//     try {
//       final response =
//           await supabase
//               .from('JoinedEvents')
//               .select()
//               .eq('event_id', widget.event['id'])
//               .eq('volunteer_id', widget.volunteerId)
//               .maybeSingle();

//       setState(() {
//         isJoined = response != null;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error checking joined status: $e");
//       setState(() => loading = false);
//     }
//   }

//   Future<void> joinEvent(BuildContext context) async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => isJoined = true);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   Future<void> leaveEvent(BuildContext context) async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => isJoined = false);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("You left this event.")));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 height: 330,
//                 width: 380,
//                 padding: const EdgeInsets.symmetric(horizontal: 25),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 25),
//                     Text(
//                       widget.event['Title'] ?? 'No Title',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.date_range_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Date'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.access_time_rounded,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Text(
//                           widget.event['Time'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.location_on_outlined,
//                           color: Colors.black54,
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             widget.event['Location'] ?? '',
//                             style: GoogleFonts.poppins(fontSize: 18),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     widget.isAdmin
//                         ? FilledButton(
//                           onPressed: () {
//                             // navigate to admin manage page if you have one
//                           },
//                           style: FilledButton.styleFrom(
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               219,
//                               42,
//                               42,
//                             ),
//                             minimumSize: const Size(350, 40),
//                           ),
//                           child: Text(
//                             "Manage Event",
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w700,
//                               fontSize: 16,
//                             ),
//                           ),
//                         )
//                         : FilledButton(
//                           onPressed:
//                               () =>
//                                   isJoined
//                                       ? leaveEvent(context)
//                                       : joinEvent(context),
//                           style: FilledButton.styleFrom(
//                             backgroundColor:
//                                 isJoined
//                                     ? Colors.grey
//                                     : const Color.fromARGB(255, 219, 42, 42),
//                             minimumSize: const Size(350, 40),
//                           ),
//                           child: Text(
//                             isJoined ? 'Leave Event' : 'Join Event',
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w700,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: 380,
//                 padding: const EdgeInsets.all(30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Description',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       widget.event['Description'] ??
//                           'No description available.',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final bool isAdmin;
//   final String? volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     this.isAdmin = false,
//     this.volunteerId,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool loading = true;
//   bool joined = false;
//   List<Map<String, dynamic>> joinedVolunteers = [];

//   @override
//   void initState() {
//     super.initState();
//     if (widget.isAdmin) {
//       loading = false;
//       fetchJoinedVolunteers();
//     } else {
//       checkIfJoined();
//     }
//   }

//   // ✅ Fetch volunteers who joined this event (for Admin)
//   Future<void> fetchJoinedVolunteers() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('volunteer_id, Volunteers(fullname, email)')
//           .eq('event_id', widget.event['id']);

//       setState(() {
//         joinedVolunteers = List<Map<String, dynamic>>.from(response);
//       });
//     } catch (e) {
//       print('Error fetching volunteers: $e');
//     }
//   }

//   // ✅ Check if volunteer already joined this event
//   Future<void> checkIfJoined() async {
//     final result = await supabase
//         .from('JoinedEvents')
//         .select()
//         .eq('event_id', widget.event['id'])
//         .eq('volunteer_id', widget.volunteerId ?? '')
//         .maybeSingle();

//     setState(() {
//       joined = result != null;
//       loading = false;
//     });
//   }

//   // ✅ Join Event
//   Future<void> joinEvent() async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => joined = true);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('You joined the event!')),
//       );
//     } catch (e) {
//       print('Error joining event: $e');
//     }
//   }

//   // ✅ Leave Event
//   Future<void> leaveEvent() async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => joined = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('You left the event!')),
//       );
//     } catch (e) {
//       print('Error leaving event: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final event = widget.event;

//     if (loading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🖼 Event Image
//             if (event['image_url'] != null && event['image_url'].isNotEmpty)
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.network(
//                   event['image_url'],
//                   width: double.infinity,
//                   height: 220,
//                   fit: BoxFit.cover,
//                 ),
//               ),

//             const SizedBox(height: 20),

//             // 🏷 Title
//             Text(
//               event['title'] ?? 'Untitled Event',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w700,
//                 fontSize: 24,
//               ),
//             ),
//             const SizedBox(height: 10),

//             // 📅 Date
//             Row(
//               children: [
//                 const Icon(Icons.calendar_month_outlined),
//                 const SizedBox(width: 6),
//                 Text(
//                   event['date'] ?? 'No date',
//                   style: GoogleFonts.poppins(fontSize: 16),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 10),

//             // 📍 Location
//             Row(
//               children: [
//                 const Icon(Icons.location_on_outlined),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(
//                     event['location'] ?? 'No location',
//                     style: GoogleFonts.poppins(fontSize: 16),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 25),

//             // 📝 Description
//             Text(
//               'Description',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 20,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 event['description'] ?? 'No description provided.',
//                 style: GoogleFonts.poppins(fontSize: 16),
//               ),
//             ),

//             const SizedBox(height: 25),

//             // 👥 Joined Volunteers (only for Admin)
//             if (widget.isAdmin && joinedVolunteers.isNotEmpty)
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Joined Volunteers (${joinedVolunteers.length})',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     ...joinedVolunteers.map((v) {
//                       final vol = v['Volunteers'];
//                       return ListTile(
//                         leading: const Icon(Icons.person_outline),
//                         title: Text(vol['fullname'] ?? 'Unknown'),
//                         subtitle: Text(vol['email'] ?? ''),
//                       );
//                     }),
//                   ],
//                 ),
//               ),

//             const SizedBox(height: 25),

//             // 🎯 Buttons (Admin: Manage | Volunteer: Join/Leave)
//             if (widget.isAdmin)
//               Center(
//                 child: FilledButton.icon(
//                   style: FilledButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 25,
//                       vertical: 15,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   icon: const Icon(Icons.edit, color: Colors.white),
//                   label: Text(
//                     'Manage Event',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => EditEvent(event: event),
//                       ),
//                     );
//                   },
//                 ),
//               )
//             else
//               Center(
//                 child: FilledButton(
//                   onPressed: joined ? leaveEvent : joinEvent,
//                   style: FilledButton.styleFrom(
//                     backgroundColor:
//                         joined ? Colors.grey.shade700 : Colors.red,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 25,
//                       vertical: 15,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: Text(
//                     joined ? 'Leave Event' : 'Join Event',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventdetails extends StatefulWidget {
//   final Map<String, dynamic> event;
//   final bool isAdmin;
//   final String? volunteerId;

//   const Eventdetails({
//     super.key,
//     required this.event,
//     this.isAdmin = false,
//     this.volunteerId,
//   });

//   @override
//   State<Eventdetails> createState() => _EventdetailsState();
// }

// class _EventdetailsState extends State<Eventdetails> {
//   final supabase = Supabase.instance.client;
//   bool loading = true;
//   bool joined = false;
//   List<Map<String, dynamic>> joinedVolunteers = [];

//   @override
//   void initState() {
//     super.initState();
//     if (widget.isAdmin) {
//       loading = false;
//       fetchJoinedVolunteers();
//     } else {
//       checkIfJoined();
//     }
//   }

//   // ✅ Fetch volunteers who joined this event (for Admin)
//   Future<void> fetchJoinedVolunteers() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('volunteer_id, Volunteers(fullname, email)')
//           .eq('event_id', widget.event['id']);

//       setState(() {
//         joinedVolunteers = List<Map<String, dynamic>>.from(response);
//       });
//     } catch (e) {
//       print('Error fetching volunteers: $e');
//     }
//   }

//   // ✅ Check if volunteer already joined this event
//   Future<void> checkIfJoined() async {
//     final result = await supabase
//         .from('JoinedEvents')
//         .select()
//         .eq('event_id', widget.event['id'])
//         .eq('volunteer_id', widget.volunteerId ?? '')
//         .maybeSingle();

//     setState(() {
//       joined = result != null;
//       loading = false;
//     });
//   }

//   // ✅ Join Event
//   Future<void> joinEvent() async {
//     try {
//       await supabase.from('JoinedEvents').insert({
//         'event_id': widget.event['id'],
//         'volunteer_id': widget.volunteerId,
//       });

//       setState(() => joined = true);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('You joined the event!')),
//       );
//     } catch (e) {
//       print('Error joining event: $e');
//     }
//   }

//   // ✅ Leave Event
//   Future<void> leaveEvent() async {
//     try {
//       await supabase
//           .from('JoinedEvents')
//           .delete()
//           .eq('event_id', widget.event['id'])
//           .eq('volunteer_id', widget.volunteerId);

//       setState(() => joined = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('You left the event!')),
//       );
//     } catch (e) {
//       print('Error leaving event: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final event = widget.event;

//     if (loading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🖼 Event Image
//             if (event['Event_image'] != null &&
//                 event['Event_image'].isNotEmpty)
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.network(
//                   event['Event_image'],
//                   width: double.infinity,
//                   height: 220,
//                   fit: BoxFit.cover,
//                 ),
//               ),

//             const SizedBox(height: 20),

//             // 🏷 Title
//             Text(
//               event['Title'] ?? 'Untitled Event',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w700,
//                 fontSize: 24,
//               ),
//             ),
//             const SizedBox(height: 10),

//             // 📅 Date + Time
//             Row(
//               children: [
//                 const Icon(Icons.calendar_month_outlined),
//                 const SizedBox(width: 6),
//                 Text(
//                   '${event['Date'] ?? ''} at ${event['Time'] ?? ''}',
//                   style: GoogleFonts.poppins(fontSize: 16),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 10),

//             // 📍 Location
//             Row(
//               children: [
//                 const Icon(Icons.location_on_outlined),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(
//                     event['Location'] ?? 'No location',
//                     style: GoogleFonts.poppins(fontSize: 16),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 25),

//             // 📝 Description
//             Text(
//               'Description',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 20,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 event['Description'] ?? 'No description provided.',
//                 style: GoogleFonts.poppins(fontSize: 16),
//               ),
//             ),

//             const SizedBox(height: 25),

//             // 👥 Joined Volunteers (only for Admin)
//             if (widget.isAdmin && joinedVolunteers.isNotEmpty)
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Joined Volunteers (${joinedVolunteers.length})',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     ...joinedVolunteers.map((v) {
//                       final vol = v['Volunteers'];
//                       return ListTile(
//                         leading: const Icon(Icons.person_outline),
//                         title: Text(vol['fullname'] ?? 'Unknown'),
//                         subtitle: Text(vol['email'] ?? ''),
//                       );
//                     }),
//                   ],
//                 ),
//               ),

//             const SizedBox(height: 25),

//             // 🎯 Buttons (Admin: Manage | Volunteer: Join/Leave)
//             if (widget.isAdmin)
//               Center(
//                 child: FilledButton.icon(
//                   style: FilledButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 25,
//                       vertical: 15,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   icon: const Icon(Icons.edit, color: Colors.white),
//                   label: Text(
//                     'Manage Event',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => EditEvent(event: event),
//                       ),
//                     );
//                   },
//                 ),
//               )
//             else
//               Center(
//                 child: FilledButton(
//                   onPressed: joined ? leaveEvent : joinEvent,
//                   style: FilledButton.styleFrom(
//                     backgroundColor:
//                         joined ? Colors.grey.shade700 : Colors.red,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 25,
//                       vertical: 15,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: Text(
//                     joined ? 'Leave Event' : 'Join Event',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:scrs/SendAnnouncment.dart';
// import 'package:scrs/Volunteers.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventList extends StatefulWidget {
//   final String? volunteerId;
//   final bool isAdmin;

//   const EventList({super.key, this.volunteerId, this.isAdmin = false});

//   @override
//   State<EventList> createState() => _EventListState();
// }

// class _EventListState extends State<EventList> {
//   final SupabaseClient _supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> events = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchEvents();
//   }

//   Future<void> fetchEvents() async {
//     try {
//       final response = await _supabase.from('Events').select();
//       setState(() {
//         events = List<Map<String, dynamic>>.from(response);
//         isLoading = false;
//       });
//     } catch (e) {
//       print("Error fetching events: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (events.isEmpty) {
//       return Center(
//         child: Text(
//           "No events available",
//           style: GoogleFonts.poppins(fontSize: 18),
//         ),
//       );
//     }

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         children:
//             events.map((event) {
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 10),
//                 child: EventCard(
//                   title: event['Title'] ?? '',
//                   location: event['Location'] ?? '',
//                   date: event['Date'] ?? '',
//                   time: event['Time'] ?? '',
//                   volunteercount:
//                       (event['Volunteers_needed'] ?? '0').toString(),
//                   imageUrl: event['Event_image'] ?? '',
//                   event: event,
//                   volunteerId: widget.volunteerId ?? '', // ✅ pass here
//                   isAdmin: widget.isAdmin, // ✅ true for admi
//                 ),
//               );
//             }).toList(),
//       ),
//     );
//   }
// }

// class VolunteerList extends StatefulWidget {
//   const VolunteerList({super.key});
//   @override
//   State<VolunteerList> createState() => _VolunteerListState();
// }

// class _VolunteerListState extends State<VolunteerList> {
//   final SupabaseClient _supabase = Supabase.instance.client;

//   Future<List<Map<String, dynamic>>> fetchVolunteers() async {
//     final response = await _supabase.from('Volunteers').select();
//     return List<Map<String, dynamic>>.from(response);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: fetchVolunteers(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasError) {
//           return Center(child: Text("Error: ${snapshot.error}"));
//         }
//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return const Center(child: Text("No volunteers found"));
//         }
//         final volunteers = snapshot.data!;
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Manage Volunteers',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 20,
//               ),
//             ),
//             SizedBox(height: 25),
//             Column(
//               children:
//                   volunteers.map((v) {
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 12),
//                       child: VolunteerCard(volunteer: v),
//                     );
//                   }).toList(),
//             ),
//             FilledButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => AdminPage()),
//                 );
//               },
//               style: FilledButton.styleFrom(
//                 backgroundColor: const Color.fromARGB(255, 207, 33, 20),
//                 padding: EdgeInsets.all(10),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.description_outlined, size: 25),
//                   SizedBox(width: 10),
//                   Text(
//                     'Send Announcements',
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class VolunteerCard extends StatelessWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerCard({super.key, required this.volunteer});

//   @override
//   Widget build(BuildContext context) {
//     final name = volunteer['fullname'] ?? 'Unknown';
//     final email = volunteer['email'] ?? 'No email';
//     final skills = volunteer['skills'] ?? 'No skills';
//     final phone = volunteer['phone_number'] ?? 'No phone number';
//     final otherskill = volunteer['otherskill'];

//     final profilePath = volunteer['profile_image'];
//     final profileUrl = volunteer['profile_image'];

//     return Center(
//       child: Container(
//         width: MediaQuery.of(context).size.width * 0.94,
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey.shade400),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Top row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.person_outline_outlined, size: 20),
//                           SizedBox(width: 5),
//                           Text(
//                             name,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(Icons.workspaces_outline, size: 20),
//                       SizedBox(width: 5),
//                       Text(skills),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(Icons.email_outlined, size: 20),
//                       SizedBox(width: 5),
//                       Text(email),
//                     ],
//                   ),
//                   SizedBox(height: 10),

//                   Row(
//                     children: [
//                       Icon(Icons.phone, size: 20),
//                       SizedBox(width: 5),
//                       Text(phone),
//                       Spacer(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 CircleAvatar(
//                   radius: 45,
//                   backgroundImage:
//                       profileUrl != null ? NetworkImage(profileUrl) : null,
//                   child:
//                       profileUrl == null
//                           ? const Icon(Icons.person, size: 30)
//                           : null,
//                 ),
//                 SizedBox(height: 20),
//                 FilledButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder:
//                             (context) => VolunteerProfile(
//                               volunteerId: volunteer['id'].toString(),
//                             ),
//                       ),
//                       // MaterialPageRoute(
//                       //   builder:
//                       //       (context) => VolunteerDetails(volunteer: volunteer),
//                       // ),
//                     );
//                   },
//                   style: FilledButton.styleFrom(
//                     padding: EdgeInsets.all(8),
//                     backgroundColor: Color.fromARGB(255, 219, 42, 42),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Text(
//                     'View details',
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 15,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class EventCard extends StatelessWidget {
//   final String title;
//   final String location;
//   final String date;
//   final String time;
//   final String volunteercount;
//   final String? imageUrl;
//   final Map<String, dynamic> event;
//   final String volunteerId;
//   final bool isAdmin;

//   const EventCard({
//     super.key,
//     required this.title,
//     required this.location,
//     required this.date,
//     required this.time,
//     required this.volunteercount,
//     required this.event,
//     required this.volunteerId,
//     this.imageUrl,
//     this.isAdmin = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ✅ Image (optional)
//           if (imageUrl != null && imageUrl!.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 imageUrl!,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder:
//                     (context, error, stackTrace) => Container(
//                       height: 120,
//                       color: Colors.grey[300],
//                       child: const Icon(Icons.image_not_supported),
//                     ),
//               ),
//             ),

//           const SizedBox(height: 10),

//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),

//           Row(
//             children: [
//               const Icon(Icons.access_time_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text(date, style: GoogleFonts.poppins(fontSize: 15)),
//               Text(' at $time', style: GoogleFonts.poppins(fontSize: 15)),
//             ],
//           ),
//           const SizedBox(height: 6),

//           Row(
//             children: [
//               const Icon(Icons.location_on_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Flexible(
//                 child: Text(location, style: GoogleFonts.poppins(fontSize: 15)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               const Icon(Icons.people_outline_outlined, color: Colors.grey),
//               const SizedBox(width: 5),
//               Text(
//                 '$volunteercount Volunteers ',
//                 style: GoogleFonts.poppins(fontSize: 15),
//               ),
//               const Spacer(),

//               // ✅ Button - always opens Eventdetails
//               FilledButton(
//                 onPressed: () {
//                   final supabase = Supabase.instance.client;
//                   final user = supabase.auth.currentUser;

//                   final bool userIsAdmin =
//                       isAdmin || (user?.email == 'admin@gmail.com');

//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (context) => Eventdetails(
//                             event: event,
//                             volunteerId: volunteerId,
//                             isAdmin: userIsAdmin,
//                           ),
//                     ),
//                   );
//                 },
//                 style: FilledButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: Text(
//                   'View Details',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Screens/Admin/EditEventPage.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ViewEventDetails extends StatefulWidget {
//   final Map<String, dynamic> event;

//   const ViewEventDetails({super.key, required this.event});

//   @override
//   State<ViewEventDetails> createState() => _ViewEventDetailsState();
// }

// class _ViewEventDetailsState extends State<ViewEventDetails> {
//   final supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> joinedVolunteers = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchJoinedVolunteers();
//   }

//   Future<void> fetchJoinedVolunteers() async {
//     try {
//       // get joined volunteers for this event
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('volunteer_id, Volunteers(fullname, email)')
//           .eq('event_id', widget.event['id']);

//       setState(() {
//         joinedVolunteers = List<Map<String, dynamic>>.from(response);
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error fetching volunteers: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final event = widget.event;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Event Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         backgroundColor: Colors.white,
//         shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             const SizedBox(height: 10),
//             // Event Info
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     event['Title'] ?? 'No Title',
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 20,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.date_range_outlined,
//                         color: Colors.black54,
//                         size: 25,
//                       ),
//                       const SizedBox(width: 15),
//                       Text(
//                         event['Date'] ?? '',
//                         style: GoogleFonts.poppins(fontSize: 18),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.access_time_rounded,
//                         color: Colors.black54,
//                         size: 25,
//                       ),
//                       const SizedBox(width: 15),
//                       Text(
//                         event['Time'] ?? '',
//                         style: GoogleFonts.poppins(fontSize: 18),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.location_on_outlined,
//                         color: Colors.black54,
//                         size: 25,
//                       ),
//                       const SizedBox(width: 15),
//                       Flexible(
//                         child: Text(
//                           event['Location'] ?? '',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   FilledButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => EditEvent(event: event),
//                         ),
//                       );
//                     },
//                     style: FilledButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                       minimumSize: const Size(double.infinity, 40),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: const Text("Edit Event"),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Description
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Description",
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 18,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     event['Description'] ?? 'No description available.',
//                     style: GoogleFonts.poppins(fontSize: 16),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Volunteers Joined
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Volunteers Joined",
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 18,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   if (isLoading)
//                     const Center(child: CircularProgressIndicator())
//                   else if (joinedVolunteers.isEmpty)
//                     Text(
//                       "No volunteers have joined yet.",
//                       style: GoogleFonts.poppins(fontSize: 16),
//                     )
//                   else
//                     Column(
//                       children:
//                           joinedVolunteers.map((v) {
//                             final volunteer = v['Volunteers'];
//                             return ListTile(
//                               leading: const Icon(
//                                 Icons.person,
//                                 color: Colors.red,
//                               ),
//                               title: Text(
//                                 volunteer?['fullname'] ?? "Unknown",
//                                 style: GoogleFonts.poppins(fontSize: 16),
//                               ),
//                               subtitle: Text(
//                                 volunteer?['email'] ?? "",
//                                 style: GoogleFonts.poppins(fontSize: 14),
//                               ),
//                             );
//                           }).toList(),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/supabase/SupabaseService.dart';

// class CreateTask extends StatefulWidget {
//   const CreateTask({super.key});

//   @override
//   State<CreateTask> createState() => _CreateTaskState();
// }

// class _CreateTaskState extends State<CreateTask> {
//   final _titlecontroller = TextEditingController();
//   final _descriptioncontroller = TextEditingController();
//   final _typecontroller = TextEditingController();
//   final _locationcontroller = TextEditingController();
//   final _phonecontroller = TextEditingController();
//   final _contactcontroller = TextEditingController();
//   final _skillsrequiredcontroller = TextEditingController();
//   final _novrequiredcontroller = TextEditingController();
//   final TextEditingController _timecontroller = TextEditingController();
//   final TextEditingController _datecontroller = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(15),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Create new Task',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       Spacer(),

//                       FilledButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,
//                           padding: EdgeInsets.all(10),

//                           shape: RoundedRectangleBorder(
//                             side: BorderSide(),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           'Cancel',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 5),
//                       FilledButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => CreateTask(),
//                             ),
//                           );
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: const Color.fromARGB(
//                             255,
//                             207,
//                             33,
//                             20,
//                           ),
//                           padding: EdgeInsets.all(10),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           'Save',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Divider(thickness: 1),
//                 SizedBox(height: 10),

//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   height: 450,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Basic Information',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 30),
//                       CustomTextfield(
//                         label: 'Task TiTle',
//                         hint: 'e.g., Emergency Response Training',
//                         controller: _titlecontroller,
//                       ),

//                       SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Description',
//                         hint:
//                             'Provite Details about the task, what volunteers will do, requirments, etc.',
//                         controller: _descriptioncontroller,
//                       ),

//                       SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Task type',
//                         hint: 'e.g., Community Support',
//                         controller: _typecontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   height: 350,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Schedule & Location',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 30),

//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           SizedBox(
//                             width: 150,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 SizedBox(height: 10),
//                                 Text(
//                                   'Time',
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 17,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                                 SizedBox(height: 8),

//                                 TextField(
//                                   controller: _timecontroller,

//                                   decoration: InputDecoration(
//                                     filled: true,
//                                     fillColor: Colors.grey.shade100,
//                                     hintText: '12:00 AM',
//                                     hintStyle: GoogleFonts.poppins(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                     contentPadding: EdgeInsets.all(15),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: BorderSide.none,
//                                     ),
//                                   ),

//                                   onTap: () async {
//                                     var time = await showTimePicker(
//                                       context: context,
//                                       initialTime: TimeOfDay.now(),
//                                     );

//                                     if (time != null) {
//                                       setState(() {
//                                         _timecontroller.text = time.format(
//                                           context,
//                                         );
//                                       });
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),

//                           SizedBox(
//                             width: 150,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 SizedBox(height: 10),
//                                 Text(
//                                   'Date',
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 17,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                   textAlign: TextAlign.start,
//                                 ),
//                                 SizedBox(height: 8),

//                                 TextField(
//                                   controller: _datecontroller,
//                                   decoration: InputDecoration(
//                                     filled: true,
//                                     fillColor: Colors.grey.shade100,
//                                     hintText: '1/1/2025',
//                                     hintStyle: GoogleFonts.poppins(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                     contentPadding: EdgeInsets.symmetric(
//                                       horizontal: 12,
//                                       vertical: 12,
//                                     ),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: BorderSide.none,
//                                     ),
//                                   ),

//                                   onTap: () async {
//                                     DateTime? dateTime = await showDatePicker(
//                                       context: context,
//                                       initialDate: DateTime.now(),
//                                       firstDate: DateTime(1950),
//                                       lastDate: DateTime(2100),
//                                     );

//                                     if (dateTime != null) {
//                                       setState(() {
//                                         _datecontroller.text =
//                                             "${dateTime.day}-${dateTime.month}-${dateTime.year}";
//                                       });
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Location',
//                         hint: 'e.g., SRCS Training Center, Khartoum',
//                         controller: _locationcontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   height: 350,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Volunteers requirements',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 30),
//                       CustomTextfield(
//                         label: 'Number of Volunteers needed',
//                         hint: 'e.g., 20',
//                         controller: _novrequiredcontroller,
//                       ),

//                       SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Skills Required',
//                         hint: 'e.g., First Aid, Translation , IT',
//                         controller: _skillsrequiredcontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   height: 350,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Contact Information',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 30),
//                       CustomTextfield(
//                         label: 'Contact Person',
//                         hint: 'e.g., Mohammed Esam',
//                         controller: _contactcontroller,
//                       ),

//                       SizedBox(height: 20),

//                       CustomTextfield(
//                         label: 'Contact Number',
//                         hint: 'e.g., +249-XXX-XXX-XXX',
//                         controller: _phonecontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 SizedBox(
//                   width: double.infinity,
//                   child: FilledButton(
//                     onPressed: () {
//                       Supabaseservice().insertEvent(
//                         _titlecontroller.text,
//                         _descriptioncontroller.text,
//                         _typecontroller.text,
//                         _datecontroller.text,
//                         _timecontroller.text,
//                         _locationcontroller.text,
//                         _novrequiredcontroller.text,
//                         _skillsrequiredcontroller.text,
//                         _contactcontroller.text,
//                         _phonecontroller.text,
//                       );
//                     },
//                     style: FilledButton.styleFrom(
//                       padding: EdgeInsets.symmetric(vertical: 10),
//                       backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: Text(
//                       'Save',
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/supabase/SupabaseService.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class CreateTask extends StatefulWidget {
//   const CreateTask({super.key});

//   @override
//   State<CreateTask> createState() => _CreateTaskState();
// }

// class _CreateTaskState extends State<CreateTask> {
//   final _titlecontroller = TextEditingController();
//   final _descriptioncontroller = TextEditingController();
//   final _typecontroller = TextEditingController();
//   final _locationcontroller = TextEditingController();
//   final _phonecontroller = TextEditingController();
//   final _contactcontroller = TextEditingController();
//   final _skillsrequiredcontroller = TextEditingController();
//   final _novrequiredcontroller = TextEditingController();
//   final TextEditingController _timecontroller = TextEditingController();
//   final TextEditingController _datecontroller = TextEditingController();

//   File? _selectedImage;

//   Future<void> _pickImage() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         _selectedImage = File(image.path);
//       });
//     }
//   }

//   Future<String?> _uploadImage(File imageFile) async {
//     try {
//       final supabase = Supabase.instance.client;

//       // Unique file name
//       final String fileName =
//           'event_${DateTime.now().millisecondsSinceEpoch}.jpg';

//       final fileBytes = await imageFile.readAsBytes();

//       // Upload to storage
//       final response = await supabase.storage
//           .from('volunteer_profiles')
//           .uploadBinary(
//             fileName,
//             fileBytes,
//             fileOptions: const FileOptions(upsert: true),
//           );

//       // Get public URL
//       final String publicUrl = supabase.storage
//           .from('volunteer_profiles')
//           .getPublicUrl(fileName);

//       return publicUrl;
//     } catch (e) {
//       debugPrint("❌ Error uploading image: $e");
//       return null;
//     }
//   }

//   void _saveEvent() async {
//     String? eventImageUrl;
//     if (_selectedImage != null) {
//       eventImageUrl = await _uploadImage(_selectedImage!);
//     }

//     await Supabaseservice().insertEvent(
//       _titlecontroller.text,
//       _descriptioncontroller.text,
//       _typecontroller.text,
//       _datecontroller.text,
//       _timecontroller.text,
//       _locationcontroller.text,
//       _novrequiredcontroller.text,
//       _skillsrequiredcontroller.text,
//       _contactcontroller.text,
//       _phonecontroller.text,
//       eventImageUrl, // 👈 NEW: event image url
//     );

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("✅ Event created successfully")),
//     );

//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 // Header Row
//                 Container(
//                   padding: const EdgeInsets.all(15),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Create new Task',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       const Spacer(),
//                       FilledButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,
//                           padding: const EdgeInsets.all(10),
//                           shape: RoundedRectangleBorder(
//                             side: const BorderSide(),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           'Cancel',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 5),
//                       FilledButton(
//                         onPressed: _saveEvent,
//                         style: FilledButton.styleFrom(
//                           backgroundColor: const Color.fromARGB(
//                             255,
//                             207,
//                             33,
//                             20,
//                           ),
//                           padding: const EdgeInsets.all(10),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           'Save',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Divider(thickness: 1),
//                 const SizedBox(height: 10),

//                 // --- IMAGE PICKER UI ---
//                 GestureDetector(
//                   onTap: _pickImage,
//                   child: Container(
//                     height: 180,
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade200,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade400),
//                     ),
//                     child:
//                         _selectedImage == null
//                             ? const Center(
//                               child: Icon(
//                                 Icons.camera_alt,
//                                 size: 50,
//                                 color: Colors.grey,
//                               ),
//                             )
//                             : ClipRRect(
//                               borderRadius: BorderRadius.circular(12),
//                               child: Image.file(
//                                 _selectedImage!,
//                                 fit: BoxFit.cover,
//                                 width: double.infinity,
//                               ),
//                             ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // --- YOUR EXISTING FORM UI ---
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 30,
//                     horizontal: 20,
//                   ),
//                   height: 450,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Basic Information',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//                       CustomTextfield(
//                         label: 'Task TiTle',
//                         hint: 'e.g., Emergency Response Training',
//                         controller: _titlecontroller,
//                       ),
//                       const SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Description',
//                         hint:
//                             'Provide details about the task, what volunteers will do, requirements, etc.',
//                         controller: _descriptioncontroller,
//                       ),
//                       const SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Task type',
//                         hint: 'e.g., Community Support',
//                         controller: _typecontroller,
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Rest of your sections (Schedule, Requirements, Contact Info) stay same...
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/supabase/SupabaseService.dart';

// class CreateTask extends StatefulWidget {
//   const CreateTask({super.key});

//   @override
//   State<CreateTask> createState() => _CreateTaskState();
// }

// class _CreateTaskState extends State<CreateTask> {
//   final _titlecontroller = TextEditingController();
//   final _descriptioncontroller = TextEditingController();
//   final _typecontroller = TextEditingController();
//   final _locationcontroller = TextEditingController();
//   final _phonecontroller = TextEditingController();
//   final _contactcontroller = TextEditingController();
//   final _skillsrequiredcontroller = TextEditingController();
//   final _novrequiredcontroller = TextEditingController();
//   final TextEditingController _timecontroller = TextEditingController();
//   final TextEditingController _datecontroller = TextEditingController();

//   File? _selectedImage; // picked image

//   Uint8List? _webImage; // for web
//   File? _mobileImage; // for mobile

//   Future<void> _pickImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);

//     if (pickedFile != null) {
//       if (kIsWeb) {
//         // Web → store as bytes
//         final bytes = await pickedFile.readAsBytes();
//         setState(() {
//           _webImage = bytes;
//         });
//       } else {
//         // Mobile → store as File
//         setState(() {
//           _mobileImage = File(pickedFile.path);
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 /// ---- HEADER ----
//                 Container(
//                   padding: EdgeInsets.all(15),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Create new Task',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       const Spacer(),
//                       FilledButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,
//                           padding: EdgeInsets.all(10),
//                           shape: RoundedRectangleBorder(
//                             side: BorderSide(),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           'Cancel',
//                           style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Divider(thickness: 1),
//                 SizedBox(height: 10),

//                 /// ---- BASIC INFO ----
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Basic Information',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Task Title',
//                         hint: 'e.g., Emergency Response Training',
//                         controller: _titlecontroller,
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Description',
//                         hint:
//                             'Provide details about the task, what volunteers will do, requirements, etc.',
//                         controller: _descriptioncontroller,
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Task type',
//                         hint: 'e.g., Community Support',
//                         controller: _typecontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 /// ---- IMAGE UPLOAD ----
//                 Container(
//                   padding: EdgeInsets.all(20),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     children: [
//                       Text(
//                         'Task Image',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       _selectedImage != null
//                           ? kIsWeb
//                               ? Image.memory(
//                                 _webImage!,
//                                 height: 150,
//                               ) // Web preview from bytes
//                               : Image.file(
//                                 _mobileImage!,
//                                 height: 150,
//                               ) // Mobile preview
//                           : Text("No image selected"),

//                       SizedBox(height: 10),
//                       FilledButton(
//                         onPressed: _pickImage,
//                         style: FilledButton.styleFrom(
//                           backgroundColor: Colors.blueGrey,
//                         ),
//                         child: Text("Pick Image"),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 /// ---- DATE, TIME, LOCATION ----
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Schedule & Location',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: TextField(
//                               controller: _timecontroller,
//                               readOnly: true,
//                               decoration: InputDecoration(
//                                 filled: true,
//                                 fillColor: Colors.grey.shade100,
//                                 hintText: '12:00 AM',
//                               ),
//                               onTap: () async {
//                                 var time = await showTimePicker(
//                                   context: context,
//                                   initialTime: TimeOfDay.now(),
//                                 );
//                                 if (time != null) {
//                                   setState(() {
//                                     _timecontroller.text = time.format(context);
//                                   });
//                                 }
//                               },
//                             ),
//                           ),
//                           SizedBox(width: 15),
//                           Expanded(
//                             child: TextField(
//                               controller: _datecontroller,
//                               readOnly: true,
//                               decoration: InputDecoration(
//                                 filled: true,
//                                 fillColor: Colors.grey.shade100,
//                                 hintText: '1/1/2025',
//                               ),
//                               onTap: () async {
//                                 DateTime? dateTime = await showDatePicker(
//                                   context: context,
//                                   initialDate: DateTime.now(),
//                                   firstDate: DateTime(1950),
//                                   lastDate: DateTime(2100),
//                                 );
//                                 if (dateTime != null) {
//                                   setState(() {
//                                     _datecontroller.text =
//                                         "${dateTime.day}-${dateTime.month}-${dateTime.year}";
//                                   });
//                                 }
//                               },
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Location',
//                         hint: 'e.g., SRCS Training Center, Khartoum',
//                         controller: _locationcontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 /// ---- REQUIREMENTS ----
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Volunteers requirements',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Number of Volunteers needed',
//                         hint: 'e.g., 20',
//                         controller: _novrequiredcontroller,
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Skills Required',
//                         hint: 'e.g., First Aid, Translation, IT',
//                         controller: _skillsrequiredcontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 /// ---- CONTACT ----
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Contact Information',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Contact Person',
//                         hint: 'e.g., Mohammed Esam',
//                         controller: _contactcontroller,
//                       ),
//                       SizedBox(height: 20),
//                       CustomTextfield(
//                         label: 'Contact Number',
//                         hint: 'e.g., +249-XXX-XXX-XXX',
//                         controller: _phonecontroller,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 15),

//                 /// ---- SAVE BUTTON ----
//                 SizedBox(
//                   width: double.infinity,
//                   child: FilledButton(
//                     onPressed: () async {
//                       String? imageUrl;

//                       if (kIsWeb && _webImage != null) {
//                         // Upload web bytes
//                         imageUrl = await Supabaseservice().uploadEventImage(
//                           _webImage!,
//                         );
//                       } else if (!kIsWeb && _mobileImage != null) {
//                         // Upload mobile file
//                         imageUrl = await Supabaseservice().uploadEventImage(
//                           _mobileImage!,
//                         );
//                       }

//                       await Supabaseservice().insertEvent(
//                         _titlecontroller.text,
//                         _descriptioncontroller.text,
//                         _typecontroller.text,
//                         _datecontroller.text,
//                         _timecontroller.text,
//                         _locationcontroller.text,
//                         _novrequiredcontroller.text,
//                         _skillsrequiredcontroller.text,
//                         _contactcontroller.text,
//                         _phonecontroller.text,
//                         imageUrl,
//                       );

//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text("✅ Task Created Successfully")),
//                       );
//                     },

//                     style: FilledButton.styleFrom(
//                       padding: EdgeInsets.symmetric(vertical: 10),
//                       backgroundColor: const Color.fromARGB(255, 219, 42, 42),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: Text(
//                       'Save',
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:scrs/Authentication/AuthServices.dart';
// import 'package:scrs/Authentication/Loginpage.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/supabase/SupabaseService.dart';

// class Registerpage extends StatefulWidget {
//   const Registerpage({super.key});

//   @override
//   State<Registerpage> createState() => _RegisterpageState();
// }

// class _RegisterpageState extends State<Registerpage> {
//   final _fullnamecontroller = TextEditingController();
//   final _emailcontroller = TextEditingController();
//   final _passwordcontroller = TextEditingController();
//   final _phoneNumbercontroller = TextEditingController();
//   final _otherSkillController = TextEditingController();

//   final authsevice = Authservice();
//   String? selectedSkill;

//   File? profileImage;

//   Future<void> pickImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         profileImage = File(pickedFile.path);
//       });
//     }
//   }

//   void signup() async {
//     final email = _emailcontroller.text;
//     final password = _passwordcontroller.text;

//     try {
//       await authsevice.signupWithEmailPassword(email, password);

//       // Upload profile image if selected
//       String? imageUrl;
//       if (profileImage != null) {
//         imageUrl = await Supabaseservice().uploadProfileImage(profileImage!);
//       }

//       // Save volunteer record
//       final chosenSkill =
//           selectedSkill == "Other" ? "Other" : selectedSkill;

//       await Supabaseservice().insertVolunteer(
//         _fullnamecontroller.text,
//         _emailcontroller.text,
//         _passwordcontroller.text,
//         _phoneNumbercontroller.text,
//         chosenSkill ?? "",
//         _otherSkillController.text,
//         imageUrl ?? "", // store image url
//       );

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Account created successfully")),
//         );
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Error : $e')));
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Center(
//           child: Column(
//             children: [
//               const SizedBox(height: 70),
//               Image.asset('Images/Logo.png', height: 100),
//               const SizedBox(height: 40),
//               Text(
//                 'Join SRCS',
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 25,
//                 ),
//               ),
//               const SizedBox(height: 40),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 14),
//                 height: 950,
//                 width: 380,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 40),
//                     Text(
//                       'Create Account',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 25,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       'Register as a volunteer',
//                       style: GoogleFonts.poppins(fontSize: 18),
//                     ),
//                     const SizedBox(height: 40),

//                     // Profile Image Picker
//                     GestureDetector(
//                       onTap: pickImage,
//                       child: CircleAvatar(
//                         radius: 50,
//                         backgroundImage: profileImage != null
//                             ? FileImage(profileImage!)
//                             : null,
//                         child: profileImage == null
//                             ? const Icon(Icons.camera_alt, size: 40)
//                             : null,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     CustomTextfield(
//                       label: 'Full Name',
//                       hint: 'Enter your Full name',
//                       controller: _fullnamecontroller,
//                     ),

//                     const SizedBox(height: 20),

//                     CustomTextfield(
//                       label: 'Email Address',
//                       hint: 'Enter your email',
//                       controller: _emailcontroller,
//                     ),

//                     const SizedBox(height: 20),

//                     CustomTextfield(
//                       label: 'Password',
//                       hint: 'Create a password',
//                       controller: _passwordcontroller,
//                     ),

//                     const SizedBox(height: 20),

//                     CustomTextfield(
//                       label: 'Phone Number',
//                       hint: 'Enter your Phone number',
//                       controller: _phoneNumbercontroller,
//                     ),

//                     const SizedBox(height: 20),

//                     // Skills Dropdown
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         "Choose your skill:",
//                         style: GoogleFonts.poppins(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),

//                     DropdownButtonFormField<String>(
//                       value: selectedSkill,
//                       items: const [
//                         DropdownMenuItem(
//                           value: "Medical",
//                           child: Text("Medical"),
//                         ),
//                         DropdownMenuItem(
//                           value: "Emergency Response",
//                           child: Text("Emergency Response"),
//                         ),
//                         DropdownMenuItem(
//                           value: "Translation",
//                           child: Text("Translation"),
//                         ),
//                         DropdownMenuItem(
//                           value: "IT Support",
//                           child: Text("IT Support"),
//                         ),
//                         DropdownMenuItem(value: "Other", child: Text("Other")),
//                       ],
//                       onChanged: (value) {
//                         setState(() {
//                           selectedSkill = value;
//                         });
//                       },
//                       decoration: InputDecoration(
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 10,
//                         ),
//                       ),
//                     ),

//                     if (selectedSkill == "Other") ...[
//                       const SizedBox(height: 20),
//                       TextField(
//                         controller: _otherSkillController,
//                         decoration: InputDecoration(
//                           labelText: "Please specify your skill",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       ),
//                     ],

//                     const SizedBox(height: 20),
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         onPressed: signup,
//                         style: FilledButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 10),
//                           backgroundColor: const Color.fromARGB(
//                             255,
//                             219,
//                             42,
//                             42,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: Text(
//                           'Sign Up',
//                           style: GoogleFonts.poppins(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     Row(
//                       children: [
//                         Text(
//                           'Already have an Account?',
//                           style: GoogleFonts.poppins(fontSize: 18),
//                         ),
//                         const SizedBox(width: 5),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const Loginpage(),
//                               ),
//                             );
//                           },
//                           child: Text(
//                             'Login Here',
//                             style: GoogleFonts.poppins(
//                               fontSize: 18,
//                               color: Color.fromARGB(255, 219, 42, 42),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EditEvent extends StatefulWidget {
//   final Map<String, dynamic> event; // receive event data

//   const EditEvent({super.key, required this.event});

//   @override
//   State<EditEvent> createState() => _EditEventState();
// }

// class _EditEventState extends State<EditEvent> {
//   final SupabaseClient _supabase = Supabase.instance.client;

//   late TextEditingController _titlecontroller;
//   late TextEditingController _descriptioncontroller;
//   late TextEditingController _typecontroller;
//   late TextEditingController _locationcontroller;
//   late TextEditingController _phonecontroller;
//   late TextEditingController _contactcontroller;
//   late TextEditingController _skillsrequiredcontroller;
//   late TextEditingController _novrequiredcontroller;
//   late TextEditingController _timecontroller;
//   late TextEditingController _datecontroller;

//   @override
//   void initState() {
//     super.initState();
//     // Pre-fill with event data
//     _titlecontroller = TextEditingController(text: widget.event['Title'] ?? '');
//     _descriptioncontroller = TextEditingController(
//       text: widget.event['Description'] ?? '',
//     );
//     _typecontroller = TextEditingController(text: widget.event['Type'] ?? '');
//     _locationcontroller = TextEditingController(
//       text: widget.event['Location'] ?? '',
//     );
//     _phonecontroller = TextEditingController(
//       text: widget.event['ContactNumber'] ?? '',
//     );
//     _contactcontroller = TextEditingController(
//       text: widget.event['ContactPerson'] ?? '',
//     );
//     _skillsrequiredcontroller = TextEditingController(
//       text: widget.event['SkillsRequired'] ?? '',
//     );
//     _novrequiredcontroller = TextEditingController(
//       text: widget.event['Volunteers_needed']?.toString() ?? '',
//     );
//     _timecontroller = TextEditingController(text: widget.event['Time'] ?? '');
//     _datecontroller = TextEditingController(text: widget.event['Date'] ?? '');
//   }

//   Future<void> _updateEvent() async {
//     try {
//       await _supabase
//           .from('Events')
//           .update({
//             'Title': _titlecontroller.text,
//             'Description': _descriptioncontroller.text,
//             'Type': _typecontroller.text,
//             'Location': _locationcontroller.text,
//             'Contact_number': _phonecontroller.text,
//             'contact_person': _contactcontroller.text,
//             'Skills_required': _skillsrequiredcontroller.text,
//             'Volunteers_needed': int.tryParse(_novrequiredcontroller.text) ?? 0,
//             'Time': _timecontroller.text,
//             'Date': _datecontroller.text,
//           })
//           .eq('id', widget.event['id']);

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Event updated successfully!')),
//       );
//       Navigator.pop(context); // go back to list after saving
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error updating event: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 // Header
//                 Container(
//                   padding: const EdgeInsets.all(15),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Edit Event',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 20,
//                         ),
//                       ),
//                       Row(
//                         children: [
//                           FilledButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             style: FilledButton.styleFrom(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.black,
//                               padding: const EdgeInsets.all(10),
//                               shape: RoundedRectangleBorder(
//                                 side: const BorderSide(),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                             child: Text(
//                               'Cancel',
//                               style: GoogleFonts.poppins(
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           FilledButton(
//                             onPressed: _updateEvent,
//                             style: FilledButton.styleFrom(
//                               backgroundColor: const Color.fromARGB(
//                                 255,
//                                 207,
//                                 33,
//                                 20,
//                               ),
//                               padding: const EdgeInsets.all(10),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                             child: Text(
//                               'Save',
//                               style: GoogleFonts.poppins(
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Divider(thickness: 1),
//                 const SizedBox(height: 10),

//                 // Basic Info Section
//                 sectionCard(
//                   title: "Basic Information",
//                   children: [
//                     CustomTextfield(
//                       label: 'Task Title',
//                       hint: 'e.g., Emergency Response Training',
//                       controller: _titlecontroller,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Description',
//                       hint: 'Provide details about the task...',
//                       controller: _descriptioncontroller,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Task type',
//                       hint: 'e.g., Community Support',
//                       controller: _typecontroller,
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 // Schedule & Location
//                 sectionCard(
//                   title: "Schedule & Location",
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         timePickerField(_timecontroller, context),
//                         datePickerField(_datecontroller, context),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Location',
//                       hint: 'e.g., SRCS Training Center, Khartoum',
//                       controller: _locationcontroller,
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 // Volunteers requirements
//                 sectionCard(
//                   title: "Volunteers requirements",
//                   children: [
//                     CustomTextfield(
//                       label: 'Number of Volunteers needed',
//                       hint: 'e.g., 20',
//                       controller: _novrequiredcontroller,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Skills Required',
//                       hint: 'e.g., First Aid, Translation , IT',
//                       controller: _skillsrequiredcontroller,
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 // Contact Info
//                 sectionCard(
//                   title: "Contact Information",
//                   children: [
//                     CustomTextfield(
//                       label: 'Contact Person',
//                       hint: 'e.g., Mohammed Esam',
//                       controller: _contactcontroller,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Contact Number',
//                       hint: 'e.g., +249-XXX-XXX-XXX',
//                       controller: _phonecontroller,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // Helper widget for sections
//   Widget sectionCard({required String title, required List<Widget> children}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//       width: double.infinity,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontWeight: FontWeight.w600,
//               fontSize: 20,
//             ),
//           ),
//           const SizedBox(height: 30),
//           ...children,
//         ],
//       ),
//     );
//   }

//   // Helper for time picker
//   Widget timePickerField(
//     TextEditingController controller,
//     BuildContext context,
//   ) {
//     return SizedBox(
//       width: 150,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Time',
//             style: GoogleFonts.poppins(
//               fontSize: 17,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           TextField(
//             controller: controller,
//             readOnly: true,
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Colors.grey.shade100,
//               hintText: '12:00 AM',
//               hintStyle: GoogleFonts.poppins(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w600,
//               ),
//               contentPadding: const EdgeInsets.all(15),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//             onTap: () async {
//               var time = await showTimePicker(
//                 context: context,
//                 initialTime: TimeOfDay.now(),
//               );
//               if (time != null) {
//                 controller.text = time.format(context);
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper for date picker
//   Widget datePickerField(
//     TextEditingController controller,
//     BuildContext context,
//   ) {
//     return SizedBox(
//       width: 150,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Date',
//             style: GoogleFonts.poppins(
//               fontSize: 17,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           TextField(
//             controller: controller,
//             readOnly: true,
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Colors.grey.shade100,
//               hintText: '1/1/2025',
//               hintStyle: GoogleFonts.poppins(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w600,
//               ),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12,
//                 vertical: 12,
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//             onTap: () async {
//               DateTime? dateTime = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime.now(),
//                 firstDate: DateTime(1950),
//                 lastDate: DateTime(2100),
//               );
//               if (dateTime != null) {
//                 controller.text =
//                     "${dateTime.day}/${dateTime.month}/${dateTime.year}";
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EditEvent extends StatefulWidget {
//   final Map<String, dynamic> event; // receive event data

//   const EditEvent({super.key, required this.event});

//   @override
//   State<EditEvent> createState() => _EditEventState();
// }

// class _EditEventState extends State<EditEvent> {
//   final SupabaseClient _supabase = Supabase.instance.client;

//   late TextEditingController _titlecontroller;
//   late TextEditingController _descriptioncontroller;
//   late TextEditingController _locationcontroller;
//   late TextEditingController _novrequiredcontroller;
//   late TextEditingController _timecontroller;
//   late TextEditingController _datecontroller;

//   @override
//   void initState() {
//     super.initState();
//     _titlecontroller = TextEditingController(text: widget.event['Title'] ?? '');
//     _descriptioncontroller = TextEditingController(
//       text: widget.event['Description'] ?? '',
//     );
//     _locationcontroller = TextEditingController(
//       text: widget.event['Location'] ?? '',
//     );
//     _novrequiredcontroller = TextEditingController(
//       text: widget.event['Volunteers_needed']?.toString() ?? '',
//     );
//     _timecontroller = TextEditingController(text: widget.event['Time'] ?? '');
//     _datecontroller = TextEditingController(text: widget.event['Date'] ?? '');
//   }

//   Future<void> _updateEvent() async {
//     try {
//       await _supabase
//           .from('Events')
//           .update({
//             'Title': _titlecontroller.text,
//             'Description': _descriptioncontroller.text,
//             'Location': _locationcontroller.text,
//             'Volunteers_needed': int.tryParse(_novrequiredcontroller.text) ?? 0,
//             'Time': _timecontroller.text,
//             'Date': _datecontroller.text,
//           })
//           .eq('id', widget.event['id']);

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('✅ Event updated successfully!')),
//       );
//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('❌ Error updating event: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 // Header
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Edit Event',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         FilledButton(
//                           onPressed: () => Navigator.pop(context),
//                           style: FilledButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.black,
//                             shape: RoundedRectangleBorder(
//                               side: const BorderSide(),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           child: Text(
//                             'Cancel',
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         FilledButton(
//                           onPressed: _updateEvent,
//                           style: FilledButton.styleFrom(
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               219,
//                               42,
//                               42,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           child: Text(
//                             'Save',
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const Divider(thickness: 1),
//                 const SizedBox(height: 10),

//                 /// ---- BASIC INFO ----
//                 _sectionCard(
//                   title: 'Basic Information',
//                   children: [
//                     CustomTextfield(
//                       label: 'Event Title',
//                       hint: 'e.g., Blood Donation Drive',
//                       controller: _titlecontroller,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Description',
//                       hint: 'Provide event details...',
//                       controller: _descriptioncontroller,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),

//                 /// ---- DATE, TIME, LOCATION ----
//                 _sectionCard(
//                   title: 'Schedule & Location',
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: TextField(
//                             controller: _timecontroller,
//                             readOnly: true,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.grey.shade100,
//                               hintText: '12:00 PM',
//                             ),
//                             onTap: () async {
//                               var time = await showTimePicker(
//                                 context: context,
//                                 initialTime: TimeOfDay.now(),
//                               );
//                               if (time != null) {
//                                 _timecontroller.text = time.format(context);
//                               }
//                             },
//                           ),
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: TextField(
//                             controller: _datecontroller,
//                             readOnly: true,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.grey.shade100,
//                               hintText: '1/1/2025',
//                             ),
//                             onTap: () async {
//                               DateTime? dateTime = await showDatePicker(
//                                 context: context,
//                                 initialDate: DateTime.now(),
//                                 firstDate: DateTime(1950),
//                                 lastDate: DateTime(2100),
//                               );
//                               if (dateTime != null) {
//                                 _datecontroller.text =
//                                     "${dateTime.day}-${dateTime.month}-${dateTime.year}";
//                               }
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextfield(
//                       label: 'Location',
//                       hint: 'e.g., SRCS Training Center, Khartoum',
//                       controller: _locationcontroller,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),

//                 /// ---- REQUIREMENTS ----
//                 _sectionCard(
//                   title: 'Volunteers Requirement',
//                   children: [
//                     CustomTextfield(
//                       label: 'Number of Volunteers needed',
//                       hint: 'e.g., 20',
//                       controller: _novrequiredcontroller,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// Helper widget for section cards
//   Widget _sectionCard({required String title, required List<Widget> children}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//       width: double.infinity,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontWeight: FontWeight.w600,
//               fontSize: 20,
//             ),
//           ),
//           const SizedBox(height: 20),
//           ...children,
//         ],
//       ),
//     );
//   }
// }
  // appBar: AppBar(
    //   backgroundColor: Colors.white,
    //   title: Column(
    //     children: [
    //       Text(
    //         'Reports & Analytics',
    //         style: GoogleFonts.poppins(
    //           fontWeight: FontWeight.w600,
    //           fontSize: 20,
    //         ),
    //       ),
    //       Text(
    //         'Performance Insights',
    //         style: GoogleFonts.poppins(
    //           fontWeight: FontWeight.w300,
    //           fontSize: 17,
    //         ),
    //       ),
    //     ],
    //   ),
    //   actions: [
    //     Padding(
    //       padding: const EdgeInsets.all(8.0),
    //       child: FilledButton(
    //         onPressed: () {
    //           Navigator.push(
    //             context,
    //             MaterialPageRoute(builder: (context) => CreateTask()),
    //           );
    //         },
    //         style: FilledButton.styleFrom(
    //           backgroundColor: const Color.fromARGB(255, 207, 33, 20),
    //           padding: EdgeInsets.all(10),
    //           shape: RoundedRectangleBorder(
    //             borderRadius: BorderRadius.circular(8),
    //           ),
    //         ),
    //         child: Row(
    //           children: [
    //             Icon(Icons.file_download_outlined, size: 25),
    //             SizedBox(width: 10),
    //             Text(
    //               'Export',
    //               style: GoogleFonts.poppins(
    //                 fontWeight: FontWeight.w600,
    //                 fontSize: 18,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ],
    // ),
      // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     // StatCard(
            //     //   title: 'Total Events',
            //     //   stat: totalEvents.toString(),
            //     //   icon: Icons.people_outline,
            //     //   iconcolor: Colors.red,
            //     //   iconcontainercolor: Color.fromARGB(255, 255, 233, 233),
            //     // ),

            //     // StatCard(
            //     //   title: 'Total Volunteers',
            //     //   stat: totalVolunteers.toString(),
            //     //   icon: Icons.event_outlined,
            //     //   iconcolor: Colors.green,
            //     //   iconcontainercolor: Color.fromARGB(255, 207, 238, 211),
            //     // ),
            //   ],
                // MaterialPageRoute(
                      //   builder:
                      //       (context) => VolunteerDetails(volunteer: volunteer),
                      // ),
            // ),