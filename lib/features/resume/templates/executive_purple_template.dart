import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class ExecutivePurpleTemplate extends StatelessWidget {
  final ResumeData data;

  const ExecutivePurpleTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _deepPurple => const Color(0xFF3B246B);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  data.fullName.split(' ').first.toUpperCase(),
                  style: GoogleFonts.outfit(
                      fontSize: _fs(42), fontWeight: FontWeight.w900, color: _deepPurple, letterSpacing: 2),
                ),
                const SizedBox(width: 8),
                Text(
                  data.fullName.split(' ').length > 1 ? data.fullName.split(' ').sublist(1).join(' ').toUpperCase() : '',
                  style: GoogleFonts.outfit(
                      fontSize: _fs(42), fontWeight: FontWeight.w300, color: Colors.grey[700], letterSpacing: 2),
                ),
              ],
            ),
          ),
          
          // Job Title Banner
          Container(
            margin: const EdgeInsets.only(left: 32),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: _deepPurple,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(0), bottomLeft: Radius.circular(0)),
            ),
            child: Text(
              data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Contact Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              [data.email, data.phoneNumber, data.address].where((s) => s.isNotEmpty).join('     '),
              style: TextStyle(fontSize: _fs(12), color: Colors.black87, fontWeight: FontWeight.w500),
            ),
          ),
          
          const SizedBox(height: 20),
          const Divider(thickness: 1, color: Colors.black26),

          // ── Body ───────────────────────────────────────────────────────
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Sidebar (Left - Deep Purple)
                Container(
                  width: 220,
                  color: _deepPurple,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.showEducation && data.education.isNotEmpty) ...[
                        _sidebarHeader('EDUCATION'),
                        ...data.education.map((e) => Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.duration.toUpperCase(), style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 10)),
                              const SizedBox(height: 4),
                              Text(e.degree, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                              Text(e.institution, style: const TextStyle(color: Colors.white70, fontSize: 10)),
                              if (e.gpa.isNotEmpty) Text("(GPA: ${e.gpa})", style: const TextStyle(color: Colors.white70, fontSize: 10)),
                            ],
                          ),
                        )),
                      ],

                      if (data.showSkills && data.skills.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        _sidebarHeader('SKILLS'),
                        ...data.skills.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              const Icon(Icons.circle, color: Colors.white, size: 4),
                              const SizedBox(width: 8),
                              Expanded(child: Text(s, style: const TextStyle(color: Colors.white, fontSize: 11))),
                            ],
                          ),
                        )),
                      ],
                    ],
                  ),
                ),

                // Main Content (Right)
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionHeader('CAREER SUMMARY'),
                        const SizedBox(height: 8),
                        Text(
                          "Professional with extensive experience in leading teams and delivering high-quality results. Seeking a position where I can apply my leadership and strategic planning skills.",
                          style: TextStyle(fontSize: _fs(12), height: 1.5, color: Colors.grey[800]),
                        ),
                        
                        const SizedBox(height: 30),
                        if (data.showExperience && data.workExperience.isNotEmpty) ...[
                          _sectionHeader('WORK EXPERIENCE'),
                          const SizedBox(height: 15),
                          ...data.workExperience.map((w) => _buildWorkItem(w)),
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

  Widget _sidebarHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2)),
          const SizedBox(height: 4),
          Container(height: 1, width: 30, color: Colors.white54),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.black, letterSpacing: 0.5),
    );
  }

  Widget _buildWorkItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.position, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(w.company, style: TextStyle(color: _deepPurple, fontWeight: FontWeight.w500, fontSize: 13)),
          Text("${w.duration.toUpperCase()} | LOCATION", style: TextStyle(fontSize: 10, color: Colors.grey[600], fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }
}
