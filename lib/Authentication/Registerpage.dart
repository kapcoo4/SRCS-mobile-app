import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scrs/Authentication/AuthServices.dart';
import 'package:scrs/Authentication/Loginpage.dart';

import 'package:scrs/models/models.dart';
import 'package:scrs/Authentication/SupabaseService.dart';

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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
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
                Column(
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
                    SizedBox(height: 20),
                    FilledButton(
                      onPressed: () {
                        pickImage();
                      },
                      child: Text('Pick Profile Image'),
                      style: FilledButton.styleFrom(
                        backgroundColor: Appcolors().deepred,
                      ),
                    ),
                    SizedBox(height: 20),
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
                          backgroundColor: Appcolors().deepred,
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already a member?',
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
                              color: Appcolors().deepred,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
