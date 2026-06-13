import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class HrBlueTemplate extends StatelessWidget {
  final ResumeData data;

  const HrBlueTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _hrBlue => const Color(0xFF1A3E7A);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          // Geometric accents
          Positioned(top: 0, left: 0, child: _triangle(40, _hrBlue, true)),
          Positioned(top: 350, left: 0, child: _triangle(40, _hrBlue, true)),
          Positioned(bottom: 0, left: 0, child: _multiTriangle(80, _hrBlue)),

          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Main Content (Left) ──────────────────────────────────
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(40, 40, 30, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (data.showExperience && data.workExperience.isNotEmpty) ...[
                          _sectionTitle('WORK EXPERIENCE'),
                          const SizedBox(height: 20),
                          ...data.workExperience.map((w) => _buildWorkItem(w)),
                        ],
                        if (data.showProjects && data.projects.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          _sectionTitle('PROJECTS'),
                          const SizedBox(height: 15),
                          ...data.projects.map((p) => Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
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

                // ── Sidebar (Right) ──────────────────────────────────────
                Expanded(
                  flex: 1,
                  child: Container(
                    color: _hrBlue,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.fullName.toUpperCase(),
                          style: GoogleFonts.outfit(
                            fontSize: _fs(28),
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const SizedBox(height: 30),

                        _sidebarContact(Icons.email, data.email),
                        _sidebarContact(Icons.phone, data.phoneNumber),
                        _sidebarContact(Icons.location_on, data.address),

                        const SizedBox(height: 40),
                        _sidebarSection('OBJECTIVE'),
                        Text(
                          "Highly motivated professional with a strong background in efficiency and results-driven collaboration.",
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: _fs(10), height: 1.5),
                        ),

                        if (data.showEducation && data.education.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _sidebarSection('EDUCATION'),
                          ...data.education.map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.degree, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                                Text(e.institution, style: const TextStyle(color: Colors.white70, fontSize: 10)),
                                Text(e.duration, style: const TextStyle(color: Colors.white54, fontSize: 9)),
                              ],
                            ),
                          )),
                        ],

                        if (data.showSkills && data.skills.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _sidebarSection('SKILLS'),
                          ...data.skills.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(s, style: const TextStyle(color: Colors.white, fontSize: 10.5)),
                          )),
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

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: _fs(18),
        fontWeight: FontWeight.w900,
        color: _hrBlue,
        letterSpacing: 1,
      ),
    );
  }

  Widget _sidebarSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15, letterSpacing: 1.5)),
          const SizedBox(height: 4),
          Container(height: 2, width: 30, color: Colors.white),
        ],
      ),
    );
  }

  Widget _sidebarContact(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10))),
        ],
      ),
    );
  }

  Widget _buildWorkItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.position, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black54)),
          Text(w.company, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.black87)),
          Text("${w.duration} | Online", style: TextStyle(fontSize: 10, color: Colors.grey[600], fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _triangle(double size, Color color, bool left) {
    return CustomPaint(
      size: Size(size, size),
      painter: _TrianglePainter(color, left),
    );
  }

  Widget _multiTriangle(double size, Color color) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned(bottom: 0, left: 0, child: _triangle(size, color, true)),
          Positioned(bottom: 0, left: size * 0.4, child: _triangle(size * 0.6, color.withOpacity(0.8), true)),
        ],
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  final bool left;
  _TrianglePainter(this.color, this.left);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    if (left) {
      path.moveTo(0, 0);
      path.lineTo(size.width, size.height / 2);
      path.lineTo(0, size.height);
    } else {
      path.moveTo(size.width, 0);
      path.lineTo(0, size.height / 2);
      path.lineTo(size.width, size.height);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
