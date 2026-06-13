import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class MintArchitectureTemplate extends StatelessWidget {
  final ResumeData data;

  const MintArchitectureTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _mint => const Color(0xFFD4EBDD);
  Color get _darkMint => const Color(0xFF2D5D4E);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          // Architectural background shapes
          Positioned(top: -40, left: 100, child: _roundedShape(160, 300, _mint)),
          Positioned(top: -100, left: -20, child: _roundedShape(120, 200, _mint.withOpacity(0.5))),
          
          SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      data.workExperience.isNotEmpty ? data.workExperience.first.position.toUpperCase() : 'PROFESSIONAL',
                      style: TextStyle(fontSize: _fs(10), color: _darkMint, letterSpacing: 2, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  data.fullName.toUpperCase(),
                  style: GoogleFonts.outfit(fontSize: _fs(40), fontWeight: FontWeight.bold, color: Colors.black87, height: 1),
                ),
                const SizedBox(height: 20),
                
                Text(
                  "Focuses on strategic growth and delivery. Dedicated to high-standard execution and team collaboration.",
                  style: TextStyle(fontSize: _fs(11), color: Colors.grey[800], height: 1.5),
                ),
                
                const SizedBox(height: 15),
                Row(
                  children: [
                    _contactBlock('EMAIL', data.email),
                    const SizedBox(width: 25),
                    _contactBlock('PHONE', data.phoneNumber),
                    const SizedBox(width: 25),
                    _contactBlock('LINKEDIN', 'linkedin.com/in/user'),
                  ],
                ),
                
                const SizedBox(height: 40),
                _sectionHeader('WORK HISTORY'),
                ...data.workExperience.map((w) => _buildExperienceItem(w)),
                
                const SizedBox(height: 30),
                _sectionHeader('EDUCATION'),
                ...data.education.map((e) => _buildEducationItem(e)),
                
                const SizedBox(height: 30),
                _sectionHeader('SKILLS'),
                Wrap(
                  spacing: 15,
                  runSpacing: 8,
                  children: data.skills.map((s) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.square, size: 8, color: _darkMint),
                      const SizedBox(width: 8),
                      Text(s, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundedShape(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(width / 2),
      ),
    );
  }

  Widget _contactBlock(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
        Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: _darkMint, letterSpacing: 1.5)),
          const Divider(thickness: 1, color: Colors.black26),
        ],
      ),
    );
  }

  Widget _buildExperienceItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(color: _darkMint, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(w.position, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text(w.duration.toUpperCase(), style: TextStyle(color: Colors.grey[600], fontSize: 9, fontWeight: FontWeight.bold)),
                  ],
                ),
                Text(w.company, style: TextStyle(color: Colors.grey[700], fontSize: 11, fontStyle: FontStyle.italic)),
                const SizedBox(height: 6),
                BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationItem(Education e) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 6, height: 6, margin: const EdgeInsets.only(top: 4, right: 10), decoration: BoxDecoration(color: _darkMint, shape: BoxShape.circle)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    Text(e.duration, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
                Text(e.institution, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
