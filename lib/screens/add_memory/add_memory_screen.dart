import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:record/record.dart';


class AddMemoryScreen extends StatefulWidget {
  const AddMemoryScreen({super.key});

  @override
  State<AddMemoryScreen> createState() => _AddMemoryScreenState();
}

class _AddMemoryScreenState extends State<AddMemoryScreen> {
  final ImagePicker _picker = ImagePicker();
  final Record _audioRecorder = Record();

  List<File> selectedImages = [];

  bool isRecording = false;
  String? audioPath;
  int? _selectedMoodIndex;
  final List<String> _moods = ['😊', '😢', '😡', '😍', '😐'];
  final List<String> _moodLabels = ['Happy', 'Sad', 'Angry', 'Love', 'Neutral'];
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        selectedImages.add(File(image.path));
      });
    }
  }

  Future<void> toggleRecording() async {
    if (!isRecording) {
      if (await _audioRecorder.hasPermission()) {
        await _audioRecorder.start();

        setState(() {
          isRecording = true;
        });
      }
    } else {
      final path = await _audioRecorder.stop();

      setState(() {
        audioPath = path;
        isRecording = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF7F2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF151A4B)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Color(0xFF6C4BFF)),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// PHOTO SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Add Photos',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF151A4B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        /// ADD PHOTO BUTTON ALWAYS FIRST
                        GestureDetector(
                          onTap: pickImage,
                          child: Container(
                            width: 110,
                            margin: const EdgeInsets.only(right: 14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: const Color(0xFFE8E3D9),
                                width: 1.4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 14,
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.add_a_photo_outlined,
                                  size: 32,
                                  color: Color(0xFF6C4BFF),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Upload',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF6C4BFF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// IMAGES
                        ...selectedImages.map(
                              (image) => Container(
                            width: 110,
                            margin: const EdgeInsets.only(right: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 18,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(22),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.file(
                                    image,
                                    fit: BoxFit.cover,
                                  ),

                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedImages.remove(image);
                                        });
                                      },
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// FORM FIELDS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  /// TITLE
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// STORY
                  TextField(
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Your Story',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      alignLabelWithHint: true,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// MOOD
                  Row(
                    children: [
                      const Text(
                        'Mood',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF151A4B),
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (_selectedMoodIndex != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3EDFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _moodLabels[_selectedMoodIndex!],
                            style: const TextStyle(
                              color: Color(0xFF6C4BFF),
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      _moods.length,
                      (index) => _buildMoodChip(index),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// VOICE NOTE
                  Row(
                    children: [
                      const Text(
                        'Voice Note',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF151A4B),
                        ),
                      ),
                      const Spacer(),

                      GestureDetector(
                        onTap: toggleRecording,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isRecording ? Icons.stop : Icons.mic,
                                color: isRecording
                                    ? Colors.red
                                    : const Color(0xFF6C4BFF),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                isRecording
                                    ? 'Recording...'
                                    : audioPath != null
                                    ? 'Voice Saved'
                                    : 'Record Voice',
                                style: const TextStyle(
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// LOCATION
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Location',
                      prefixIcon: const Icon(Icons.location_on_outlined,
                          color: Color(0xFF6C4BFF)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    controller: TextEditingController(
                        text: 'Marina Beach, Chennai'),
                  ),

                  const SizedBox(height: 16),

                  /// DATE
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Date',
                      prefixIcon: const Icon(Icons.calendar_today_outlined,
                          color: Color(0xFF6C4BFF)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    controller: TextEditingController(
                        text: '12 May 2024, 6:30 PM'),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildMoodChip(int index) {
    final isSelected = _selectedMoodIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMoodIndex = index;
        });
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFF3EDFF)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF6C4BFF)
                : Colors.grey.shade300,
          ),
        ),
        child: Center(
          child: Text(
            _moods[index],
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
