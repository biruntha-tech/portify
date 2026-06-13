import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class CreativePinkTemplate extends StatelessWidget {
  final ResumeData data;

  const CreativePinkTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _softPink => const Color(0xFFFFF0F0);
  Color get _accentRed => const Color(0xFFFF5252);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Sidebar (Soft Pink) ──────────────────────────────────────
            Container(
              width: 200,
              color: _softPink,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.fullName,
                    style: GoogleFonts.merriweather(
                      fontSize: _fs(24),
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: _accentRed.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      data.workExperience.isNotEmpty ? data.workExperience.first.position : 'Designer',
                      style: TextStyle(
                        color: _accentRed,
                        fontSize: _fs(10),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  _circularIconHeader(Icons.alternate_email, 'CONTACT'),
                  _infoText(data.email),
                  _infoText(data.phoneNumber),
                  _infoText(data.address),

                  const SizedBox(height: 30),
                  _circularIconHeader(Icons.school, 'EDUCATION'),
                  ...data.education.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                        Text(e.institution, style: TextStyle(color: Colors.grey[700], fontSize: 10)),
                        Text(e.duration, style: TextStyle(color: _accentRed, fontSize: 9, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  )),

                  const SizedBox(height: 30),
                  _circularIconHeader(Icons.star, 'SKILLS'),
                  ...data.skills.map((s) => Row(
                    children: [
                      const Text('• ', style: TextStyle(color: Colors.black54)),
                      Expanded(child: Text(s, style: const TextStyle(color: Colors.black87, fontSize: 10.5))),
                    ],
                  )),
                ],
              ),
            ),

            // ── Main Content ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.work, color: _accentRed, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'WORK EXPERIENCE',
                          style: GoogleFonts.inter(
                            fontSize: _fs(16),
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ...data.workExperience.map((w) => _buildExperienceBlock(w)),
                    
                    if (data.showProjects && data.projects.isNotEmpty) ...[
                      const SizedBox(height: 30),
                       Row(
                        children: [
                          Icon(Icons.rocket_launch, color: _accentRed, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'PROJECTS',
                            style: GoogleFonts.inter(
                              fontSize: _fs(16),
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ...data.projects.map((p) => _buildProjectBlock(p)),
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

  Widget _circularIconHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(shape: BoxShape.circle, color: _accentRed),
            child: Icon(icon, color: Colors.white, size: 14),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _infoText(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, left: 30),
      child: Text(text, style: TextStyle(color: Colors.black87, fontSize: _fs(10.5))),
    );
  }

  Widget _buildExperienceBlock(WorkExperience w) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.position, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          Text(w.company, style: TextStyle(color: _accentRed, fontWeight: FontWeight.bold, fontSize: 12)),
          Row(
            children: [
              const Icon(Icons.calendar_month, color: Colors.grey, size: 12),
              const SizedBox(width: 4),
              Text(w.duration, style: TextStyle(color: Colors.grey[600], fontSize: 10)),
            ],
          ),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _buildProjectBlock(Project p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          if (p.link.isNotEmpty)
            Text(p.link, style: TextStyle(color: Colors.blue[600], fontSize: 10.5)),
          const SizedBox(height: 4),
          BulletList(items: p.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }
}
