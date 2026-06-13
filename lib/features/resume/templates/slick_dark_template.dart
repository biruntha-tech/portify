import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class SlickDarkTemplate extends StatelessWidget {
  final ResumeData data;

  const SlickDarkTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _darkBg => const Color(0xFF1A1A1A);
  Color get _accent => const Color(0xFFFFD600); // Yellow from image

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Left Column (Dark) ───────────────────────────────────────
            Container(
              width: 200,
              color: _darkBg,
              child: Column(
                children: [
                   if (data.profilePhoto != null)
                    Image.file(
                      data.profilePhoto!,
                      width: 200,
                      height: 220,
                      fit: BoxFit.cover,
                    )
                  else
                    Container(
                      width: 200,
                      height: 220,
                      color: Colors.grey[800],
                      child: const Icon(Icons.person, size: 80, color: Colors.white24),
                    ),
                  
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sidebarHeader('ABOUT ME'),
                        Text(
                          data.workExperience.isNotEmpty 
                            ? "Professional with experience in ${data.workExperience.first.position}." 
                            : "Motivated individual seeking new opportunities.",
                          style: TextStyle(color: Colors.white70, fontSize: _fs(10), height: 1.5),
                        ),
                        const SizedBox(height: 30),
                        _sidebarHeader('SKILLS'),
                        ...data.skills.map((s) => _buildSkillBar(s)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Right Column (Light) ──────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  // Name Section with Yellow Accent
                  Stack(
                    children: [
                      Positioned(
                        bottom: 4,
                        left: 20,
                        child: Container(
                          width: 200,
                          height: 12,
                          color: _accent,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 32),
                        child: Text(
                          data.fullName.toUpperCase(),
                          style: GoogleFonts.oswald(
                            fontSize: _fs(38),
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  // Contact Row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 10, 32, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(data.address, style: TextStyle(color: Colors.grey[600], fontSize: _fs(11))),
                         Text("Phone: ${data.phoneNumber}", style: TextStyle(color: Colors.grey[600], fontSize: _fs(11))),
                         Text("Email: ${data.email}", style: TextStyle(color: Colors.grey[600], fontSize: _fs(11))),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (data.showExperience && data.workExperience.isNotEmpty) ...[
                          _sectionHeader('EXPERIENCE'),
                          ...data.workExperience.map((w) => _buildWorkItem(w)),
                        ],
                        if (data.showEducation && data.education.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          _sectionHeader('EDUCATION'),
                          ...data.education.map((e) => _buildEduItem(e)),
                        ],
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sidebarHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.oswald(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSkillBar(String skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill, style: const TextStyle(color: Colors.white, fontSize: 10)),
          const SizedBox(height: 4),
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.8, // Static 80% for looks
              child: Container(color: _accent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.oswald(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const Divider(thickness: 1, color: Colors.black),
        ],
      ),
    );
  }

  Widget _buildWorkItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${w.position.toUpperCase()} (${w.duration})",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          Text(w.company, style: TextStyle(color: Colors.grey[700], fontSize: 12)),
          const SizedBox(height: 4),
          BulletList(items: w.points, fontSize: _fs(10), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildEduItem(Education e) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${e.degree.toUpperCase()} (${e.duration})",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          Text(e.institution, style: TextStyle(color: Colors.grey[700], fontSize: 11)),
        ],
      ),
    );
  }
}
