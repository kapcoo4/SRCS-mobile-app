import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:scrs/models/models.dart'; // for CustomTextfield
import 'package:scrs/Authentication/SupabaseService.dart';

class EditProfilePage extends StatefulWidget {
  final String volunteerId;

  const EditProfilePage({
    super.key,
    required this.volunteerId,
    required Map<String, dynamic> volunteer,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _fullnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otherSkillController = TextEditingController();

  String? selectedSkill;
  String? _currentImageUrl; // current profile image from DB
  File? _newImage; // newly picked image

  @override
  void initState() {
    super.initState();
    _fetchVolunteerData();
  }

  Future<void> _fetchVolunteerData() async {
    final supabase = Supabase.instance.client;

    final response =
        await supabase
            .from('Volunteers')
            .select()
            .eq('id', widget.volunteerId)
            .maybeSingle();

    if (response != null) {
      setState(() {
        _fullnameController.text = response['fullname'] ?? '';
        _emailController.text = response['email'] ?? '';
        _phoneController.text = response['phone_number'] ?? '';
        selectedSkill = response['skills'];
        if (selectedSkill == 'Other') {
          _otherSkillController.text = response['otherskill'] ?? '';
        }
        _currentImageUrl = response['profile_image']; // image from DB
      });
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _newImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final supabase = Supabase.instance.client;
    String? imageUrl = _currentImageUrl;

    // Upload new image if selected
    if (_newImage != null) {
      imageUrl = await Supabaseservice().uploadProfileImage(
        _newImage!,
        _emailController.text,
      );
    }

    await supabase
        .from('Volunteers')
        .update({
          'fullname': _fullnameController.text,
          'email': _emailController.text,
          'phone_number': _phoneController.text,
          'skills': selectedSkill,
          'otherskill':
              selectedSkill == 'Other' ? _otherSkillController.text : null,
          'profile_image': imageUrl,
        })
        .eq('id', widget.volunteerId);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully")),
      );
      Navigator.pop(context);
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
                  'Edit Profile',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),
                const SizedBox(height: 40),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextfield(
                        label: 'Full Name',
                        hint: 'Enter your Full name',
                        controller: _fullnameController,
                      ),
                      const SizedBox(height: 20),

                      CustomTextfield(
                        label: 'Email Address',
                        hint: 'Your email',
                        controller: _emailController,
                        // readOnly: true,
                      ),
                      const SizedBox(height: 20),

                      CustomTextfield(
                        label: 'Phone Number',
                        hint: 'Enter your phone number',
                        controller: _phoneController,
                      ),
                      const SizedBox(height: 20),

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
                            value: "IT support",
                            child: Text("IT support"),
                          ),
                          DropdownMenuItem(
                            value: "Other",
                            child: Text("Other"),
                          ),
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

                      const SizedBox(height: 30),

                      // Profile image section
                      if (_currentImageUrl != null && _newImage == null)
                        CircleAvatar(
                          radius: 70,
                          backgroundImage: NetworkImage(_currentImageUrl!),
                        ),
                      if (_newImage != null)
                        CircleAvatar(
                          radius: 70,
                          backgroundImage: FileImage(_newImage!),
                        ),

                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _pickImage,
                        style: FilledButton.styleFrom(
                          backgroundColor: Appcolors().deepred,
                        ),
                        child: const Text('Change Profile Image'),
                      ),

                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _updateProfile,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            backgroundColor: Appcolors().deepred,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Save Changes',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
