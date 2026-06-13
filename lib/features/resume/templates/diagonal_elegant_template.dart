import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class DiagonalElegantTemplate extends StatelessWidget {
  final ResumeData data;

  const DiagonalElegantTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _beige => const Color(0xFFE8E0D5);
  Color get _lightGrey => const Color(0xFFF0F0F0);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Container(
            height: 140,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            color: _beige,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        data.fullName.toUpperCase(),
                        style: GoogleFonts.merriweather(fontSize: _fs(32), fontWeight: FontWeight.w900, color: Colors.black, letterSpacing: 2),
                      ),
                      Text(
                        (data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL').toUpperCase(),
                        style: const TextStyle(fontSize: 10, letterSpacing: 4, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Row(
              children: [
                // Diagonal Sidebar
                SizedBox(
                  width: 220,
                  child: Stack(
                    children: [
                      Container(color: _lightGrey),
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _DiagonalSidebarPainter(Colors.white),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (data.profilePhoto != null)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: CircleAvatar(radius: 50, backgroundImage: FileImage(data.profilePhoto!)),
                              ),
                            
                            _sideHeader('CONTACT'),
                            _sideInfo(data.phoneNumber),
                            _sideInfo(data.email),
                            _sideInfo(data.address),
                            
                            const SizedBox(height: 30),
                            _sideHeader('EDUCATION'),
                            ...data.education.map((e) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.institution, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
                                  Text(e.degree, style: const TextStyle(fontSize: 9)),
                                  Text(e.duration, style: const TextStyle(fontSize: 8, color: Colors.grey)),
                                ],
                              ),
                            )),
                            
                            const SizedBox(height: 30),
                            _sideHeader('SKILLS'),
                            ...data.skills.map((s) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(s.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Main Body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionHeading('PROFILE'),
                        Text(
                          "Experienced professional with a strong track record of successful outcomes. Highly analytical and detail-oriented with a commitment to professional growth and team excellence.",
                          style: TextStyle(fontSize: _fs(10.5), height: 1.6, color: Colors.black87),
                        ),
                        
                        const SizedBox(height: 40),
                        _sectionHeading('PROFESSIONAL EXPERIENCE'),
                        ...data.workExperience.map((w) => _buildExperience(w)),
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

  Widget _sideHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
    );
  }

  Widget _sideInfo(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(text, style: const TextStyle(fontSize: 10)),
    );
  }

  Widget _sectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.merriweather(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          const Divider(thickness: 1, color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildExperience(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.company.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
          Text(w.position, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 11)),
          Text(w.duration, style: const TextStyle(fontSize: 9, color: Colors.grey)),
          const SizedBox(height: 10),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }
}

class _DiagonalSidebarPainter extends CustomPainter {
  final Color color;
  _DiagonalSidebarPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 100);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
