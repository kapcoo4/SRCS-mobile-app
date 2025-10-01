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