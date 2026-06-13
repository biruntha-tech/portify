import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class BlushPinkTemplate extends StatelessWidget {
  final ResumeData data;

  const BlushPinkTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _blush => const Color(0xFFF7A7A7);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Sidebar (Left) ───────────────────────────────────────────
            Container(
              width: 200,
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Center(
                    child: data.profilePhoto != null
                        ? CircleAvatar(radius: 60, backgroundImage: FileImage(data.profilePhoto!), backgroundColor: _blush)
                        : CircleAvatar(radius: 60, backgroundColor: _blush, child: const Icon(Icons.person, size: 60, color: Colors.white)),
                  ),
                  const SizedBox(height: 20),
                  Text(data.fullName.toUpperCase(), style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 40),
                  
                  _sidebarBlock('ABOUT ME', "Highly creative professional with a passion for design and innovation."),
                  _sidebarBlock('CONTACT', "${data.phoneNumber}\n${data.email}\n${data.address}"),
                  
                  if (data.showSkills && data.skills.isNotEmpty)
                    _sidebarBlock('LANGUAGES', data.skills.join('\n')),
                ],
              ),
            ),

            // ── Main Content (Right) ─────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _sectionTitle('PROFESSIONAL EXPERIENCE'),
                      ...data.workExperience.map((w) => _buildExperience(w)),
                    ],

                    if (data.showEducation && data.education.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _sectionTitle('FORMAL EDUCATION'),
                      ...data.education.map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.institution.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(e.degree, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
                            Text(e.duration, style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic)),
                          ],
                        ),
                      )),
                    ],
                    
                    if (data.showSkills && data.skills.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _sectionTitle('PERSONAL SKILL'),
                      ...data.skills.take(4).map((s) => _buildSkillRow(s)),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sidebarBlock(String title, String content) {
    return Container(
      width: double.infinity,
      color: _blush.withOpacity(0.3),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 10, height: 1.4)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: _blush)),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _buildExperience(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.company.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text(w.position, style: TextStyle(color: _blush, fontWeight: FontWeight.bold, fontSize: 12)),
          Text(w.duration, style: const TextStyle(fontSize: 10, fontStyle: FontStyle.italic)),
          const SizedBox(height: 6),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildSkillRow(String skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill, style: const TextStyle(fontSize: 11)),
          const SizedBox(height: 4),
          Row(
            children: List.generate(5, (index) => Container(
              margin: const EdgeInsets.only(right: 5),
              width: 30, height: 6,
              color: index < 3 ? _blush : Colors.grey[200],
            )),
          ),
        ],
      ),
    );
  }
}
