import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class PlayfulPurpleTemplate extends StatelessWidget {
  final ResumeData data;

  const PlayfulPurpleTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _purple => const Color(0xFF6D4BB3);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F7FF),
      child: Stack(
        children: [
          // Background circles
          Positioned(top: -50, right: -50, child: _circle(180, _purple.withOpacity(0.1))),
          Positioned(top: 20, right: 10, child: _ring(100, _purple.withOpacity(0.2))),
          Positioned(bottom: -30, left: -30, child: _circle(120, _purple.withOpacity(0.15))),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      if (data.profilePhoto != null)
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: _purple, width: 2)),
                          child: CircleAvatar(radius: 50, backgroundImage: FileImage(data.profilePhoto!)),
                        )
                      else
                        CircleAvatar(radius: 50, backgroundColor: _purple.withOpacity(0.1), child: Icon(Icons.person, size: 40, color: _purple)),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Hey", style: GoogleFonts.caveat(fontSize: _fs(32), color: _purple, fontWeight: FontWeight.bold)),
                            Text("I'm ${data.fullName.split(' ').first}!", style: GoogleFonts.outfit(fontSize: _fs(42), fontWeight: FontWeight.w900, color: Colors.black87, height: 1)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    [data.email, data.phoneNumber, data.address].where((s) => s.isNotEmpty).join('  |  '),
                    style: TextStyle(color: _purple, fontSize: _fs(11), fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),

                  _sectionHeading('ABOUT ME'),
                  Text(
                    "I am a passionate and creative professional looking to bring my unique skills and perspective to a new team. I love tackling challenges and learning new things every day!",
                    style: TextStyle(color: Colors.black87, fontSize: _fs(12), height: 1.6),
                  ),

                  const SizedBox(height: 30),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionHeading('EXPERIENCE'),
                              ...data.workExperience.map((w) => _buildWorkItem(w)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 24),
                        // Right Column
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionHeading('SKILLS'),
                              ...data.skills.map((s) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  children: [
                                    Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: _purple)),
                                    const SizedBox(width: 8),
                                    Text(s.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 0.5)),
                                  ],
                                ),
                              )),
                              const SizedBox(height: 30),
                              _sectionHeading('EDUCATION'),
                              ...data.education.map((e) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                                    Text(e.institution, style: TextStyle(color: Colors.grey[700], fontSize: 10)),
                                  ],
                                ),
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(color: _purple, borderRadius: BorderRadius.circular(8)),
                      child: const Text("I can't wait to meet you!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w900, color: _purple, letterSpacing: 1.2)),
    );
  }

  Widget _buildWorkItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.position, style: TextStyle(color: _purple, fontWeight: FontWeight.bold, fontSize: 14)),
          Text(w.company, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }

  Widget _ring(double size, Color color) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 10)));
  }
}
