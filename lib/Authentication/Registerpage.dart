import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scrs/Authentication/AuthServices.dart';
import 'package:scrs/Authentication/Loginpage.dart';

import 'package:scrs/models/models.dart';
import 'package:scrs/supabase/SupabaseService.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> {
  final _fullnamecontroller = TextEditingController();
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  final _phoneNumbercontroller = TextEditingController();
  final _otherSkillController = TextEditingController();

  final authsevice = Authservice();

  // Dropdown state
  String? selectedSkill;

  void signup() async {
    final email = _emailcontroller.text;
    final password = _passwordcontroller.text;

    try {
      await authsevice.signupWithEmailPassword(email, password);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error : $e')));
      }
    }
  }

  File? _selectedImage;

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 70),
              Image.asset('Images/Logo.png', height: 100),
              const SizedBox(height: 40),
              Text(
                'Join SRCS',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 25,
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                height: 1000,
                width: 380,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Create Account',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Register as a volunteer',
                      style: GoogleFonts.poppins(fontSize: 18),
                    ),
                    const SizedBox(height: 40),

                    CustomTextfield(
                      label: 'Full Name',
                      hint: 'Enter your Full name',
                      controller: _fullnamecontroller,
                    ),

                    const SizedBox(height: 20),

                    CustomTextfield(
                      label: 'Email Address',
                      hint: 'Enter your email',
                      controller: _emailcontroller,
                    ),

                    const SizedBox(height: 20),

                    CustomTextfield(
                      label: 'Password',
                      hint: 'Create a password',
                      controller: _passwordcontroller,
                    ),

                    const SizedBox(height: 20),

                    CustomTextfield(
                      label: 'Phone Number',
                      hint: 'Enter your Phone number',
                      controller: _phoneNumbercontroller,
                    ),

                    const SizedBox(height: 20),

                    // Skills Dropdown
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Choose your skill:",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: selectedSkill,
                      items: const [
                        DropdownMenuItem(
                          value: "Medical",
                          child: Text("Medical"),
                        ),
                        DropdownMenuItem(
                          value: "Emergency Response",
                          child: Text("Emergency Response"),
                        ),
                        DropdownMenuItem(
                          value: "Translation",
                          child: Text("Translation"),
                        ),
                        DropdownMenuItem(
                          value: "IT Support",
                          child: Text("IT Support"),
                        ),
                        DropdownMenuItem(value: "Other", child: Text("Other")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedSkill = value;
                        });
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),

                    if (selectedSkill == "Other") ...[
                      const SizedBox(height: 20),
                      TextField(
                        controller: _otherSkillController,
                        decoration: InputDecoration(
                          labelText: "Please specify your skill",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                    FilledButton(
                      onPressed: () {
                        pickImage();
                      },
                      child: Text('Pick Profile Image'),
                    ),
                    if (_selectedImage != null)
                      CircleAvatar(
                        radius: 70,
                        backgroundImage: FileImage(_selectedImage!),
                      ),

                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () async {
                          String? imageUrl;

                          if (_selectedImage != null) {
                            imageUrl = await Supabaseservice()
                                .uploadProfileImage(
                                  _selectedImage!,
                                  _emailcontroller.text,
                                );
                          }
                          // Decide final skill
                          final chosenSkill =
                              selectedSkill == "Other"
                                  ? "Other"
                                  : selectedSkill;

                          Supabaseservice().insertVolunteer(
                            _fullnamecontroller.text,
                            _emailcontroller.text,
                            _passwordcontroller.text,
                            _phoneNumbercontroller.text,
                            chosenSkill ?? "",
                            _otherSkillController.text,
                            imageUrl,
                          );
                          signup();
                        },

                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          backgroundColor: const Color.fromARGB(
                            255,
                            219,
                            42,
                            42,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Sign Up',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Text(
                          'Already have an Account?',
                          style: GoogleFonts.poppins(fontSize: 18),
                        ),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Loginpage(),
                              ),
                            );
                          },
                          child: Text(
                            'Login Here',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Color.fromARGB(255, 219, 42, 42),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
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
