import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class SageProfessionalTemplate extends StatelessWidget {
  final ResumeData data;

  const SageProfessionalTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _sage => const Color(0xFF7E9680);
  Color get _darkSage => const Color(0xFF5E7060);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  color: _sage,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.fullName,
                        style: GoogleFonts.outfit(fontSize: _fs(34), fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL',
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  height: 160,
                  color: _darkSage,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("SUMMARY/OBJECTIVE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1)),
                      const SizedBox(height: 8),
                      Text(
                        "Experienced professional with a proven track record of delivering high-quality results. Skilled in strategic planning and collaborative execution.",
                        style: TextStyle(color: Colors.white70, fontSize: _fs(9.5), height: 1.4),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ── Body ───────────────────────────────────────────────────────
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Sidebar (Left - Light Sage Tint)
                Container(
                  width: 200,
                  color: _sage.withOpacity(0.1),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sidebarInfo(data.phoneNumber),
                      _sidebarInfo(data.email),
                      _sidebarInfo(data.address),
                      const Divider(height: 40),

                      if (data.showSkills && data.skills.isNotEmpty) ...[
                        const Text("SKILLS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
                        const SizedBox(height: 12),
                        BulletList(items: data.skills, fontSize: _fs(10.5), color: Colors.black87),
                      ],

                      const SizedBox(height: 20),
                      const Text("CERTIFICATIONS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                      const SizedBox(height: 8),
                      Text("Professional Certification relevant to the field.", style: TextStyle(fontSize: _fs(9.5), color: Colors.black87)),
                    ],
                  ),
                ),

                // Main Content (Right)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (data.showExperience && data.workExperience.isNotEmpty) ...[
                          _sectionHeader('WORK EXPERIENCE'),
                          ...data.workExperience.map((w) => _buildWorkItem(w)),
                        ],

                        if (data.showEducation && data.education.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          _sectionHeader('EDUCATION'),
                          ...data.education.map((e) => _buildEduItem(e)),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarInfo(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 10)),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
    );
  }

  Widget _buildWorkItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(w.position.toUpperCase(), style: TextStyle(color: _sage, fontWeight: FontWeight.bold, fontSize: 13)),
              const Text(' // ', style: TextStyle(color: Colors.grey, fontSize: 13)),
              Expanded(child: Text(w.company, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          Text(w.duration, style: const TextStyle(fontSize: 10, fontStyle: FontStyle.italic, color: Colors.grey)),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildEduItem(Education e) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(e.institution, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Row(
            children: [
              Text(e.degree, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Text(" | ${e.duration}", style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
