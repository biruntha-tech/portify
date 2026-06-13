import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class BlueRibbonTemplate extends StatelessWidget {
  final ResumeData data;

  const BlueRibbonTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _ribbonBlue => const Color(0xFF00B0FF);
  Color get _darkSide => const Color(0xFF212121);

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
              color: _darkSide,
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  data.profilePhoto != null
                      ? CircleAvatar(radius: 50, backgroundImage: FileImage(data.profilePhoto!))
                      : CircleAvatar(radius: 50, backgroundColor: Colors.grey[800], child: const Icon(Icons.person, size: 50, color: Colors.white24)),
                  const SizedBox(height: 40),
                  
                  _sidebarSection('Contact'),
                  _sidebarInfo(Icons.phone, data.phoneNumber),
                  _sidebarInfo(Icons.email, data.email),
                  _sidebarInfo(Icons.location_on, data.address),
                  
                  _sidebarSection('Education'),
                  ...data.education.map((e) => Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.degree, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                        Text(e.duration, style: const TextStyle(color: Colors.white70, fontSize: 9)),
                        Text("GPA: ${e.gpa}", style: const TextStyle(color: Colors.white70, fontSize: 9)),
                      ],
                    ),
                  )),
                  
                  _sidebarSection('Skills'),
                  ...data.skills.map((s) => Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, color: Colors.white, size: 4),
                        const SizedBox(width: 8),
                        Expanded(child: Text(s, style: const TextStyle(color: Colors.white, fontSize: 10))),
                      ],
                    ),
                  )),
                ],
              ),
            ),

            // ── Main Content (Right) ─────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 50, 30, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.fullName,
                          style: GoogleFonts.outfit(fontSize: _fs(34), fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        Text(
                          data.workExperience.isNotEmpty ? data.workExperience.first.position : 'PROFESSIONAL',
                          style: TextStyle(fontSize: _fs(16), color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Divider(thickness: 1),
                  ),
                  
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _mainSectionTitle('About Me'),
                          Text(
                            "Resourceful professional with a commitment to high-quality project delivery and cross-functional leadership. Expert in driving progress and efficiency.",
                            style: TextStyle(fontSize: _fs(11), height: 1.5),
                          ),
                          const SizedBox(height: 30),
                          
                          _mainSectionTitle('Experience'),
                          ...data.workExperience.map((w) => _buildExperienceItem(w)),
                        ],
                      ),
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

  Widget _sidebarSection(String title) {
    return Container(
      width: double.infinity,
      color: _ribbonBlue,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: const EdgeInsets.only(bottom: 15, top: 20),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
      ),
    );
  }

  Widget _sidebarInfo(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 12),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 10))),
        ],
      ),
    );
  }

  Widget _mainSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 4),
          Container(height: 2, width: 40, color: _ribbonBlue),
        ],
      ),
    );
  }

  Widget _buildExperienceItem(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.duration, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey)),
          Text(w.company, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Text(w.position, style: TextStyle(color: _ribbonBlue, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(10.5), color: Colors.black87),
        ],
      ),
    );
  }
}
