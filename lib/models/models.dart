import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Admin/VolunteerDetailspage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CustomTextfield extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  const CustomTextfield({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          minLines: 1,
          maxLines: null,

          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.black, width: 2),
            ),
            filled: true,
            fillColor: Colors.grey.shade100,
            hintText: hint,
            hintStyle: GoogleFonts.poppins(),
          ),
        ),
      ],
    );
  }
}

//
class PieChartKey extends StatelessWidget {
  final Color color;
  final String skill;
  final String numberofvolunteers;

  const PieChartKey({
    super.key,
    required this.skill,
    required this.numberofvolunteers,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.circle, color: color, size: 20),
            SizedBox(width: 5),
            Text(skill, style: GoogleFonts.poppins(fontSize: 16)),
          ],
        ),

        Row(
          children: [
            Text(
              numberofvolunteers,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 5),
            Text('volunteers', style: GoogleFonts.poppins(fontSize: 16)),
          ],
        ),
      ],
    );
  }
}

class FullVolunteerCard extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String location;

  final String profileimage;
  const FullVolunteerCard({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.profileimage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // CircleAvatar(
          //   radius: 70,
          //   backgroundImage: AssetImage("Images/profile.jpg"),
          // ),
          CircleAvatar(
            radius: 70,
            backgroundImage:
                profileimage.isNotEmpty
                    ? NetworkImage(profileimage) // ✅ show uploaded image
                    : const AssetImage("Images/profile.jpg")
                        as ImageProvider, // fallback
          ),
          SizedBox(height: 40),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.email_outlined),
              SizedBox(width: 5),
              Text(
                email,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.phone_outlined),
              SizedBox(width: 5),
              Text(
                phone,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on_outlined),
              SizedBox(width: 5),
              Text(
                location,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

// class FullVolunteerCard extends StatelessWidget {
//   final String name;
//   final String email;
//   final String phone;
//   final String location;
//   final String profileimage; // Supabase storage file path

//   const FullVolunteerCard({
//     super.key,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.location,
//     required this.profileimage,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Convert the file path into a Supabase public URL
//     final imageUrl =
//         profileimage.isNotEmpty
//             ? Supabase.instance.client.storage
//                 .from('volunteer_pfp') // your bucket name
//                 .getPublicUrl(profileimage)
//             : '';

//     return Container(
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 70,
//             backgroundImage:
//                 imageUrl.isNotEmpty
//                     ? NetworkImage(imageUrl)
//                     : const AssetImage("assets/images/profile.jpg")
//                         as ImageProvider,
//           ),
//           const SizedBox(height: 40),
//           Text(
//             name,
//             style: GoogleFonts.poppins(
//               fontWeight: FontWeight.w600,
//               fontSize: 18,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.email_outlined),
//               const SizedBox(width: 5),
//               Text(
//                 email,
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.phone_outlined),
//               const SizedBox(width: 5),
//               Text(
//                 phone,
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.location_on_outlined),
//               const SizedBox(width: 5),
//               Text(
//                 location,
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
