import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class AcademicSerifTemplate extends StatelessWidget {
  final ResumeData data;

  const AcademicSerifTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _peach => const Color(0xFFFDEBD0);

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
              color: _peach,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (data.showEducation && data.education.isNotEmpty) ...[
                    _sidebarHeader('Education'),
                    ...data.education.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.duration, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
                          const SizedBox(height: 4),
                          Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                          Text(e.institution, style: const TextStyle(fontSize: 10)),
                          if (e.gpa.isNotEmpty) Text("GPA — ${e.gpa}", style: const TextStyle(fontSize: 10)),
                        ],
                      ),
                    )),
                    const Divider(color: Colors.black26),
                  ],
                  
                  const SizedBox(height: 10),
                  _sidebarHeader('Personal Information'),
                  _infoPair('Email', data.email),
                  _infoPair('Phone', data.phoneNumber),
                  _infoPair('Address', data.address),
                  const Divider(color: Colors.black26),

                  if (data.showSkills && data.skills.isNotEmpty) ...[
                    _sidebarHeader('Skills'),
                    ...data.skills.map((s) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                          Expanded(child: Text(s, style: const TextStyle(fontSize: 10))),
                        ],
                      ),
                    )),
                  ],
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
                    // Name Section with highlight
                    Stack(
                      children: [
                        Positioned(right: 0, bottom: 0, child: Container(height: 25, width: 200, color: _peach.withOpacity(0.5))),
                        Text(
                          data.fullName,
                          style: GoogleFonts.merriweather(fontSize: _fs(32), fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _sectionHeader('Employment'),
                      ...data.workExperience.map((w) => _buildExperienceItem(w)),
                    ],

                    if (data.showProjects && data.projects.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _sectionHeader('Honors & Projects'),
                      ...data.projects.map((p) => _buildProjectItem(p)),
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

  Widget _sidebarHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Text(title, style: GoogleFonts.merriweather(fontSize: 14, fontWeight: FontWeight.bold)),
    );
  }

  Widget _infoPair(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
          Text(value, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.merriweather(fontSize: 18, fontWeight: FontWeight.bold)),
        const Divider(color: Colors.black, thickness: 1),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildExperienceItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.duration.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(w.position, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const Text(' | ', style: TextStyle(fontSize: 13)),
              Expanded(child: Text(w.company, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 6),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildProjectItem(Project p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          BulletList(items: p.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }
}
