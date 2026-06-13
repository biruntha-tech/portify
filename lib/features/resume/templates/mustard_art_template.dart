import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class MustardArtTemplate extends StatelessWidget {
  final ResumeData data;

  const MustardArtTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _mustard => const Color(0xFFB48E19);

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
              width: 180,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mustard name block
                  Container(
                    width: double.infinity,
                    color: _mustard,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.fullName.split(' ').join('\n').toUpperCase(),
                          style: GoogleFonts.outfit(
                            fontSize: _fs(20),
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          (data.workExperience.isNotEmpty ? data.workExperience.first.position : 'ART DIRECTOR').toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w300),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  _sidebarInfo(Icons.email, data.email),
                  _sidebarInfo(Icons.phone, data.phoneNumber),
                  _sidebarInfo(Icons.location_on, data.address),

                  if (data.showEducation && data.education.isNotEmpty) ...[
                    const SizedBox(height: 30),
                    _sectionLabel('EDUCATION'),
                    ...data.education.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                          Text(e.institution, style: TextStyle(color: Colors.grey[700], fontSize: 10)),
                          Text(e.duration, style: TextStyle(color: Colors.grey[500], fontSize: 9)),
                        ],
                      ),
                    )),
                  ],

                  if (data.showSkills && data.skills.isNotEmpty) ...[
                    const SizedBox(height: 30),
                    _sectionLabel('SKILLS'),
                    BulletList(items: data.skills, fontSize: _fs(10), color: Colors.black87),
                  ],
                ],
              ),
            ),

            // ── Main Content (Right) ─────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 40, 30, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _mainHeader('WORK EXPERIENCE'),
                      const SizedBox(height: 15),
                      ...data.workExperience.map((w) => _buildWorkRow(w)),
                    ],
                    if (data.showProjects && data.projects.isNotEmpty) ...[
                      const SizedBox(height: 25),
                      _mainHeader('PROJECTS'),
                      const SizedBox(height: 15),
                      ...data.projects.map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.title, style: TextStyle(color: _mustard, fontWeight: FontWeight.bold, fontSize: 13, decoration: TextDecoration.underline)),
                            const SizedBox(height: 4),
                            BulletList(items: p.points, fontSize: _fs(10.5), color: Colors.black87),
                          ],
                        ),
                      )),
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

  Widget _sectionLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w900, fontSize: 14, color: Colors.black87, letterSpacing: 1.5)),
    );
  }

  Widget _mainHeader(String title) {
    return Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.black87, letterSpacing: 1.5));
  }

  Widget _sidebarInfo(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 12),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.black87, fontSize: 9))),
        ],
      ),
    );
  }

  Widget _buildWorkRow(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(w.position, style: TextStyle(color: _mustard, fontWeight: FontWeight.bold, fontSize: 14, decoration: TextDecoration.underline)),
              const Text('  |  ', style: TextStyle(color: Colors.grey, fontSize: 14)),
              Expanded(child: Text(w.company, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black54))),
            ],
          ),
          Text("${w.duration.toUpperCase()}  |  LOCATION", style: TextStyle(fontSize: 9, color: Colors.grey[600], fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }
}
