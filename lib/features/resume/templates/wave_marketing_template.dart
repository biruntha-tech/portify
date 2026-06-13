import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class WaveMarketingTemplate extends StatelessWidget {
  final ResumeData data;

  const WaveMarketingTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _blueWave => const Color(0xFF1565C0);
  Color get _orangeWave => const Color(0xFFFF9800);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // ── Header with Waves ──────────────────────────────────────────
          Stack(
            children: [
              CustomPaint(
                size: const Size(double.infinity, 120),
                painter: _WavePainter(_blueWave, _orangeWave),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 20, 32, 0),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                      child: data.profilePhoto != null
                          ? CircleAvatar(radius: 40, backgroundImage: FileImage(data.profilePhoto!))
                          : CircleAvatar(radius: 40, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, size: 40, color: Colors.grey)),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Text(data.address, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                          Text(data.email, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                          Text(data.phoneNumber, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),
          Text(
            "Professional Resume for Job",
            style: GoogleFonts.outfit(fontSize: _fs(24), fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: const Divider(thickness: 1),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.fullName.toUpperCase(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  
                  _sectionTitle('PROFESSIONAL SUMMARY'),
                  Text(
                    "Dynamic professional with experience in strategic planning and execution. Proven track record of increasing efficiency and delivering high-impact results for top-tier companies.",
                    style: TextStyle(fontSize: _fs(11), height: 1.5),
                  ),
                  
                  const SizedBox(height: 30),
                  if (data.showExperience && data.workExperience.isNotEmpty) ...[
                    _sectionTitle('PROFESSIONAL EXPERIENCE'),
                    ...data.workExperience.map((w) => _buildExperience(w)),
                  ],

                  if (data.showEducation && data.education.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _sectionTitle('EDUCATION'),
                    ...data.education.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.institution, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text("${e.degree} | ${e.duration}", style: const TextStyle(fontSize: 12, color: Colors.black54)),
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
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 20),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1)),
    );
  }

  Widget _buildExperience(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.position, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text("${w.company} — LOCATION", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black54)),
          Text(w.duration, style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: Colors.grey)),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color blue;
  final Color orange;
  _WavePainter(this.blue, this.orange);

  @override
  void paint(Canvas canvas, Size size) {
    final paintBlue = Paint()..color = blue;
    final paintOrange = Paint()..color = orange;

    final pathOrange = Path();
    pathOrange.moveTo(0, 0);
    pathOrange.lineTo(size.width, 0);
    pathOrange.quadraticBezierTo(size.width * 0.8, size.height * 0.6, size.width * 0.5, size.height * 0.4);
    pathOrange.quadraticBezierTo(size.width * 0.2, size.height * 0.2, 0, size.height * 0.6);
    pathOrange.close();
    canvas.drawPath(pathOrange, paintOrange);

    final pathBlue = Path();
    pathBlue.moveTo(0, 0);
    pathBlue.lineTo(size.width, 0);
    pathBlue.quadraticBezierTo(size.width * 0.9, size.height * 0.4, size.width * 0.6, size.height * 0.3);
    pathBlue.quadraticBezierTo(size.width * 0.3, size.height * 0.2, 0, size.height * 0.4);
    pathBlue.close();
    canvas.drawPath(pathBlue, paintBlue);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
