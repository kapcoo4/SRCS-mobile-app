import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/Authentication/SupabaseService.dart';

class CreateTask extends StatefulWidget {
  const CreateTask({super.key});

  @override
  State<CreateTask> createState() => _CreateTaskState();
}

class _CreateTaskState extends State<CreateTask> {
  final _titlecontroller = TextEditingController();
  final _descriptioncontroller = TextEditingController();
  // final _typecontroller = TextEditingController();
  final _locationcontroller = TextEditingController();
  // final _phonecontroller = TextEditingController();
  // final _contactcontroller = TextEditingController();
  // final _skillsrequiredcontroller = TextEditingController();
  final _novrequiredcontroller = TextEditingController();
  final TextEditingController _timecontroller = TextEditingController();
  final TextEditingController _datecontroller = TextEditingController();

  Uint8List? _webImage; // for web
  File? _mobileImage; // for mobile

  /// Pick an image (works for both web and mobile)
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (kIsWeb) {
        final bytes = await pickedFile.readAsBytes();
        setState(() => _webImage = bytes);
      } else {
        setState(() => _mobileImage = File(pickedFile.path));
      }
    }
  }

  /// Save task to Supabase
  Future<void> _saveTask() async {
    String? imageUrl;

    if (kIsWeb && _webImage != null) {
      imageUrl = await Supabaseservice().uploadEventImage(_webImage!);
    } else if (!kIsWeb && _mobileImage != null) {
      imageUrl = await Supabaseservice().uploadEventImage(_mobileImage!);
    }

    await Supabaseservice().insertEvent(
      _titlecontroller.text,
      _descriptioncontroller.text,
      // _typecontroller.text,
      _datecontroller.text,
      _timecontroller.text,
      _locationcontroller.text,
      _novrequiredcontroller.text,
      // _skillsrequiredcontroller.text,
      // _contactcontroller.text,
      // _phonecontroller.text,
      imageUrl,
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("✅ Task Created Successfully")));

    Navigator.pop(context); // Close page after save
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                /// ---- HEADER ----
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Create new Task',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () => Navigator.pop(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.all(10),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(thickness: 1),
                const SizedBox(height: 10),

                /// ---- BASIC INFO ----
                _sectionCard(
                  title: 'Basic Information',
                  children: [
                    CustomTextfield(
                      label: 'Task Title',
                      hint: 'e.g., Emergency Response Training',
                      controller: _titlecontroller,
                    ),
                    const SizedBox(height: 20),
                    CustomTextfield(
                      label: 'Description',
                      hint: 'Provide task details, requirements, etc.',
                      controller: _descriptioncontroller,
                    ),
                    const SizedBox(height: 20),
                    // CustomTextfield(
                    //   label: 'Task type',
                    //   hint: 'e.g., Community Support',
                    //   controller: _typecontroller,
                    // ),
                  ],
                ),
                const SizedBox(height: 20),

                /// ---- IMAGE UPLOAD ----
                _sectionCard(
                  title: 'Task Image',
                  children: [
                    _webImage != null || _mobileImage != null
                        ? kIsWeb
                            ? Image.memory(_webImage!, height: 150)
                            : Image.file(_mobileImage!, height: 150)
                        : const Text("No image selected"),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: _pickImage,
                      style: FilledButton.styleFrom(
                        backgroundColor: Appcolors().deepred,
                      ),
                      child: const Text("Pick Image"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                /// ---- DATE, TIME, LOCATION ----
                _sectionCard(
                  title: 'Schedule & Location',
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _timecontroller,
                            readOnly: true,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade100,
                              hintText: '12:00 AM',
                            ),
                            onTap: () async {
                              var time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (time != null) {
                                _timecontroller.text = time.format(context);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: TextField(
                            controller: _datecontroller,
                            readOnly: true,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade100,
                              hintText: '1/1/2025',
                            ),
                            onTap: () async {
                              DateTime? dateTime = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1950),
                                lastDate: DateTime(2100),
                              );
                              if (dateTime != null) {
                                _datecontroller.text =
                                    "${dateTime.day}-${dateTime.month}-${dateTime.year}";
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CustomTextfield(
                      label: 'Location',
                      hint: 'e.g., SRCS Training Center, Khartoum',
                      controller: _locationcontroller,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                /// ---- REQUIREMENTS ----
                _sectionCard(
                  title: 'Volunteers requirements',
                  children: [
                    CustomTextfield(
                      label: 'Number of Volunteers needed',
                      hint: 'e.g., 20',
                      controller: _novrequiredcontroller,
                    ),
                    const SizedBox(height: 20),
                    // CustomTextfield(
                    //   label: 'Skills Required',
                    //   hint: 'e.g., First Aid, Translation, IT',
                    //   controller: _skillsrequiredcontroller,
                    // ),
                  ],
                ),
                const SizedBox(height: 20),

                /// ---- CONTACT ----
                // _sectionCard(
                //   title: 'Contact Information',
                //   children: [
                //     CustomTextfield(
                //       label: 'Contact Person',
                //       hint: 'e.g., Mohammed Esam',
                //       controller: _contactcontroller,
                //     ),
                //     const SizedBox(height: 20),
                //     CustomTextfield(
                //       label: 'Contact Number',
                //       hint: 'e.g., +249-XXX-XXX-XXX',
                //       controller: _phonecontroller,
                //     ),
                //   ],
                // ),
                const SizedBox(height: 15),

                /// ---- SAVE BUTTON ----
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _saveTask,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      backgroundColor: const Color.fromARGB(255, 219, 42, 42),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Save',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Helper widget for section cards
  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }
}
