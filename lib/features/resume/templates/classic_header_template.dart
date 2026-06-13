import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class ClassicHeaderTemplate extends StatelessWidget {
  final ResumeData data;

  const ClassicHeaderTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _headerColor => const Color(0xFF333E4D);
  Color get _sectionBarColor => const Color(0xFFF0F2F5);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Container(
            color: _headerColor,
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                if (data.profilePhoto != null)
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24, width: 4),
                    ),
                    child: Image.file(data.profilePhoto!, height: 120, width: 110, fit: BoxFit.cover),
                  )
                else
                  Container(
                    height: 120, width: 110,
                    color: Colors.white10,
                    child: const Icon(Icons.person, size: 60, color: Colors.white24),
                  ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.fullName,
                        style: GoogleFonts.sourceSans3(color: Colors.white, fontSize: _fs(28), fontWeight: FontWeight.bold),
                      ),
                      Text(
                        data.workExperience.isNotEmpty ? data.workExperience.first.position : 'Professional',
                        style: TextStyle(color: Colors.white70, fontSize: _fs(14), fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 16),
                      _headerContactRow(Icons.phone, 'Phone:', data.phoneNumber),
                      _headerContactRow(Icons.location_on, 'Address:', data.address),
                      _headerContactRow(Icons.email, 'Email:', data.email),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Summary / Headline ─────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            color: Colors.grey[100],
            child: Text(
              "Experienced professional dedicated to delivering high-quality results and continuous improvement in all projects.",
              style: TextStyle(fontSize: _fs(12), color: Colors.black87),
            ),
          ),

          // ── Body ───────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                if (data.showExperience && data.workExperience.isNotEmpty) ...[
                  _sectionHeader('EXPERIENCE'),
                  ...data.workExperience.map((w) => _buildRowItem(w.duration, w.position, w.company, w.points)),
                ],
                if (data.showEducation && data.education.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _sectionHeader('EDUCATION'),
                  ...data.education.map((e) => _buildRowItem(e.duration, e.degree, e.institution, [if (e.gpa.isNotEmpty) "GPA: ${e.gpa}", ...e.points])),
                ],
                if (data.showSkills && data.skills.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _sectionHeader('SKILLS'),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(data.skills.join(', '), style: TextStyle(fontSize: _fs(12))),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerContactRow(IconData icon, String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(child: Text(value, style: const TextStyle(color: Colors.white, fontSize: 11))),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Container(
      width: double.infinity,
      color: _sectionBarColor,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      margin: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildRowItem(String date, String title, String subtitle, List<String> points) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(date, style: TextStyle(fontSize: 10.5, color: Colors.grey[700], fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(subtitle, style: TextStyle(color: Colors.grey[700], fontSize: 12.5, fontWeight: FontWeight.w500)),
                const SizedBox(height: 6),
                BulletList(items: points, fontSize: _fs(11), color: Colors.black87),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
