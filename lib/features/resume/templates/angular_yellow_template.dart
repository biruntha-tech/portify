import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class AngularYellowTemplate extends StatelessWidget {
  final ResumeData data;

  const AngularYellowTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _accentYellow => const Color(0xFFF9A825);
  Color get _charcoalGreen => const Color(0xFF2C2C2C);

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
              width: 220,
              color: _charcoalGreen,
              child: Column(
                children: [
                  // Photo with Angular Cut
                  Stack(
                    children: [
                      if (data.profilePhoto != null)
                        Image.file(data.profilePhoto!, height: 200, width: 220, fit: BoxFit.cover)
                      else
                        Container(height: 200, width: 220, color: Colors.grey[800], child: const Icon(Icons.person, size: 80, color: Colors.white24)),
                      Positioned(
                        top: 0,
                        left: 0,
                        child: CustomPaint(
                          size: const Size(60, 60),
                          painter: _AngularCutPainter(_accentYellow),
                        ),
                      ),
                    ],
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sidebarHeading(Icons.person, 'CONTACT ME'),
                        _sidebarInfo(data.email),
                        _sidebarInfo(data.phoneNumber),
                        _sidebarInfo(data.address),
                        
                        const SizedBox(height: 30),
                        _sidebarHeading(Icons.group, 'REFERENCES'),
                        const Text("John Doe / CEO", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        const Text("john@example.com", style: TextStyle(color: Colors.white70, fontSize: 10)),
                        
                        if (data.showEducation && data.education.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _sidebarHeading(Icons.school, 'EDUCATION'),
                          ...data.education.map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.institution.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                                Text(e.degree, style: TextStyle(color: _accentYellow, fontSize: 10)),
                                Text(e.duration, style: const TextStyle(color: Colors.white70, fontSize: 9)),
                              ],
                            ),
                          )),
                        ],
                      ],
                    ),
                  ),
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
                    // Header
                    Text(
                      data.fullName.toUpperCase(),
                      style: GoogleFonts.oswald(fontSize: _fs(36), fontWeight: FontWeight.bold, color: _charcoalGreen, letterSpacing: 2),
                    ),
                    Text(
                      (data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL').toUpperCase(),
                      style: TextStyle(fontSize: _fs(14), color: _accentYellow, letterSpacing: 3, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    const Divider(thickness: 1, color: Colors.black12),
                    const SizedBox(height: 30),

                    _mainSectionHeading('ABOUT ME'),
                    Text(
                      "Highly motivated and creative professional with a proven track record. Seeking a challenging role to leverage my technical skills and innovative mindset.",
                      style: TextStyle(fontSize: _fs(11), color: Colors.black87, height: 1.5),
                    ),
                    
                    const SizedBox(height: 30),
                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _mainSectionHeading('JOB EXPERIENCE'),
                      ...data.workExperience.map((w) => _buildWorkExperience(w)),
                    ],

                    if (data.showSkills && data.skills.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _mainSectionHeading('SKILLS'),
                      Wrap(
                        spacing: 20,
                        runSpacing: 10,
                        children: data.skills.map((s) => _buildSkillItem(s)).toList(),
                      ),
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

  Widget _sidebarHeading(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
            child: Icon(icon, color: _charcoalGreen, size: 12),
          ),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _sidebarInfo(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, left: 30),
      child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 10)),
    );
  }

  Widget _mainSectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(width: 8, height: 8, color: _accentYellow),
          const SizedBox(width: 10),
          Text(title, style: GoogleFonts.oswald(fontSize: 18, fontWeight: FontWeight.bold, color: _charcoalGreen, letterSpacing: 1.5)),
        ],
      ),
    );
  }

  Widget _buildWorkExperience(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(w.position.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text(w.duration, style: TextStyle(color: _accentYellow, fontWeight: FontWeight.bold, fontSize: 10)),
            ],
          ),
          Text(w.company, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 6),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildSkillItem(String skill) {
    return SizedBox(
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            children: List.generate(5, (index) => Container(
              margin: const EdgeInsets.only(right: 2),
              width: 15, height: 3,
              color: index < 4 ? _accentYellow : Colors.grey[300],
            )),
          ),
        ],
      ),
    );
  }
}

class _AngularCutPainter extends CustomPainter {
  final Color color;
  _AngularCutPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
