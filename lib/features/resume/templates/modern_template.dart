import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class ModernTemplate extends StatelessWidget {
  final ResumeData data;

  const ModernTemplate({super.key, required this.data});

  Color get _accent => Color(data.accentColorValue);
  double _fs(double base) => base * data.fontSizeScale;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Sidebar ──────────────────────────────────────────────────
            Container(
              width: 180,
              color: _accent.withAlpha(220),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (data.profilePhoto != null)
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: FileImage(data.profilePhoto!),
                    )
                  else
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 50, color: Colors.white.withAlpha(180)),
                    ),
                  const SizedBox(height: 20),
                  _sidebarTitle('CONTACT'),
                  const Divider(color: Colors.white54),
                  _contactItem(Icons.phone, data.phoneNumber),
                  _contactItem(Icons.email, data.email),
                  _contactItem(Icons.location_on, data.address),

                  if (data.showSkills && data.skills.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _sidebarTitle('SKILLS'),
                    const Divider(color: Colors.white54),
                    ...data.skills.map((s) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 5, height: 5,
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle, color: Colors.white70),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(s,
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: _fs(12))),
                              ),
                            ],
                          ),
                        )),
                  ],

                  // QR Code at bottom of sidebar
                  if (data.showQrCode && data.qrLink.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: QrImageView(
                          data: data.qrLink,
                          size: 70,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Center(
                      child: Text('Scan Me',
                          style: TextStyle(
                              color: Colors.white70, fontSize: _fs(8))),
                    ),
                  ],
                ],
              ),
            ),

            // ── Main Content ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.fullName.toUpperCase(),
                      style: GoogleFonts.outfit(
                          fontSize: _fs(28), fontWeight: FontWeight.bold),
                    ),

                    if (data.showEducation && data.education.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _sectionTitle('EDUCATION'),
                      ...data.education.map((e) => _itemBlock(
                          e.degree,
                          e.institution,
                          e.duration,
                          [if (e.gpa.isNotEmpty) "GPA: ${e.gpa}", ...e.points])),
                    ],

                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _sectionTitle('WORK EXPERIENCE'),
                      ...data.workExperience.map((w) => _itemBlock(
                          w.position, w.company, w.duration, w.points)),
                    ],

                    if (data.showProjects && data.projects.isNotEmpty) ...[
                      _sectionTitle('PROJECTS'), // Changed from _sectionHeader to _sectionTitle to match existing method
                      ...data.projects.map(
                          (p) => _itemBlock(p.title, p.link, '', p.points)), // Changed from _buildItem to _itemBlock to match existing method
                      const SizedBox(height: 12),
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

  Widget _sidebarTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: _fs(14)),
    );
  }

  Widget _contactItem(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 14),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: TextStyle(color: Colors.white70, fontSize: _fs(11))),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
              fontSize: _fs(16),
              fontWeight: FontWeight.bold,
              color: _accent),
        ),
        Divider(color: _accent.withAlpha(100)),
      ],
    );
  }

  Widget _itemBlock(
      String title, String subtitle, String duration, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title,
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold, fontSize: _fs(13))),
              ),
              Text(duration,
                  style: TextStyle(color: Colors.grey[600], fontSize: _fs(10))),
            ],
          ),
          Text(subtitle,
              style: TextStyle(color: Colors.blueGrey, fontSize: _fs(12))),
          if (items.isNotEmpty)
            BulletList(
              items: items,
              fontSize: _fs(11),
              color: Colors.black87,
            ),
        ],
      ),
    );
  }
}
