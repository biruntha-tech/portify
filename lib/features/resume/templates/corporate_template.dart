import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class CorporateTemplate extends StatelessWidget {
  final ResumeData data;

  const CorporateTemplate({super.key, required this.data});

  Color get _accent => Color(data.accentColorValue);
  double _fs(double base) => base * data.fontSizeScale;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Center(
            child: Column(
              children: [
                Text(
                  data.fullName.toUpperCase(),
                  style: GoogleFonts.merriweather(
                    fontSize: _fs(24),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    color: _accent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  [data.email, data.phoneNumber, data.address]
                      .where((s) => s.isNotEmpty)
                      .join(' | '),
                  style: GoogleFonts.inter(
                      fontSize: _fs(10), color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Divider(thickness: 1.5, color: _accent),

          if (data.showEducation && data.education.isNotEmpty) ...[
            _sectionHeader('EDUCATION'),
            ...data.education.map((e) => _buildItem(
                e.degree,
                e.institution,
                e.duration,
                [if (e.gpa.isNotEmpty) "GPA: ${e.gpa}", ...e.points])),
            const SizedBox(height: 12),
          ],

          if (data.showExperience && data.workExperience.isNotEmpty) ...[
            _sectionHeader('EXPERIENCE'),
            ...data.workExperience.map((w) =>
                _buildItem(w.position, w.company, w.duration, w.points)),
            const SizedBox(height: 12),
          ],

          if (data.showSkills && data.skills.isNotEmpty) ...[
            _sectionHeader('SKILLS'),
            Text(
              data.skills.join(' • '),
              style: GoogleFonts.inter(
                  fontSize: _fs(11), fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
          ],

          if (data.showProjects && data.projects.isNotEmpty) ...[
            _sectionHeader('PROJECTS'),
            ...data.projects.map(
                (p) => _buildItem(p.title, p.link, '', p.points)),
            const SizedBox(height: 12),
          ],

          // ── QR Code ────────────────────────────────────────────────────
          if (data.showQrCode && data.qrLink.isNotEmpty)
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Divider(color: _accent.withAlpha(80)),
                  const SizedBox(height: 8),
                  QrImageView(
                    data: data.qrLink,
                    size: 64,
                    backgroundColor: Colors.white,
                    eyeStyle: QrEyeStyle(
                        eyeShape: QrEyeShape.square, color: _accent),
                  ),
                  const SizedBox(height: 4),
                  Text('Scan for Profile',
                      style: TextStyle(
                          fontSize: _fs(8), color: Colors.grey[500])),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: _fs(13),
          fontWeight: FontWeight.bold,
          color: _accent,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildItem(
      String title, String subtitle, String duration, List<String> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: _fs(13))),
              ),
              if (duration.isNotEmpty)
                Text(duration,
                    style: TextStyle(fontSize: _fs(11), color: Colors.grey[600])),
            ],
          ),
          Text(subtitle,
              style: TextStyle(fontSize: _fs(12), color: Colors.blueGrey)),
          if (items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: BulletList(
                items: items,
                fontSize: _fs(11),
                color: Colors.black87,
              ),
            ),
        ],
      ),
    );
  }
}
