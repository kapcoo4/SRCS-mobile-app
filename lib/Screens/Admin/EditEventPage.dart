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

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/Authentication/SupabaseService.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditEvent extends StatefulWidget {
  final Map<String, dynamic> event; // receive event data

  const EditEvent({super.key, required this.event});

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  final SupabaseClient _supabase = Supabase.instance.client;

  late TextEditingController _titlecontroller;
  late TextEditingController _descriptioncontroller;
  late TextEditingController _locationcontroller;
  late TextEditingController _novrequiredcontroller;
  late TextEditingController _timecontroller;
  late TextEditingController _datecontroller;

  Uint8List? _webImage; // For web
  File? _mobileImage; // For mobile
  String? _currentImageUrl; // Existing event image

  @override
  void initState() {
    super.initState();

    // Pre-fill with event data
    _titlecontroller = TextEditingController(text: widget.event['Title'] ?? '');
    _descriptioncontroller = TextEditingController(
      text: widget.event['Description'] ?? '',
    );
    _locationcontroller = TextEditingController(
      text: widget.event['Location'] ?? '',
    );
    _novrequiredcontroller = TextEditingController(
      text: widget.event['Volunteers_needed']?.toString() ?? '',
    );
    _timecontroller = TextEditingController(text: widget.event['Time'] ?? '');
    _datecontroller = TextEditingController(text: widget.event['Date'] ?? '');

    _currentImageUrl = widget.event['Image']; // load existing image
  }

  /// Pick an image (web + mobile)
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

  /// Update event in Supabase
  Future<void> _updateEvent() async {
    try {
      String? imageUrl = _currentImageUrl;

      // If user picked a new image, upload it
      if (kIsWeb && _webImage != null) {
        imageUrl = await Supabaseservice().uploadEventImage(_webImage!);
      } else if (!kIsWeb && _mobileImage != null) {
        imageUrl = await Supabaseservice().uploadEventImage(_mobileImage!);
      }

      await _supabase
          .from('Events')
          .update({
            'Title': _titlecontroller.text,
            'Description': _descriptioncontroller.text,
            'Location': _locationcontroller.text,
            'Volunteers_needed':
                int.tryParse(_novrequiredcontroller.text.trim()) ?? 0,
            'Time': _timecontroller.text,
            'Date': _datecontroller.text,
            'Event_image': imageUrl,
          })
          .eq('id', widget.event['id']);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Event updated successfully!')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('❌ Error updating event: $e')));
    }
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
                // ---- HEADER ----
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Edit Event',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      children: [
                        FilledButton(
                          onPressed: () => Navigator.pop(context),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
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
                        const SizedBox(width: 10),
                        FilledButton(
                          onPressed: _updateEvent,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              219,
                              42,
                              42,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Save',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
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
                      label: 'Event Title',
                      hint: 'e.g., Blood Donation Drive',
                      controller: _titlecontroller,
                    ),
                    const SizedBox(height: 20),
                    CustomTextfield(
                      label: 'Description',
                      hint: 'Provide event details...',
                      controller: _descriptioncontroller,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                /// ---- IMAGE SECTION ----
                _sectionCard(
                  title: 'Event Image',
                  children: [
                    if (_webImage != null)
                      Image.memory(_webImage!, height: 150)
                    else if (_mobileImage != null)
                      Image.file(_mobileImage!, height: 150)
                    else if (_currentImageUrl != null &&
                        _currentImageUrl!.isNotEmpty)
                      Image.network(_currentImageUrl!, height: 150)
                    else
                      const Text("No image selected"),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: _pickImage,
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                      ),
                      child: const Text("Change Image"),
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
                              hintText: '12:00 PM',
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
                  title: 'Volunteers Requirement',
                  children: [
                    CustomTextfield(
                      label: 'Number of Volunteers needed',
                      hint: 'e.g., 20',
                      controller: _novrequiredcontroller,
                    ),
                  ],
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
