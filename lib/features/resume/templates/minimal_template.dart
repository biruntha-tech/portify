import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class MinimalTemplate extends StatelessWidget {
  final ResumeData data;

  const MinimalTemplate({super.key, required this.data});

  Color get _accent => Color(data.accentColorValue);
  double _fs(double base) => base * data.fontSizeScale;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Text(
            data.fullName,
            style: GoogleFonts.roboto(
                fontSize: _fs(32),
                fontWeight: FontWeight.w300,
                color: _accent),
          ),
          const SizedBox(height: 4),
          Text(
            [data.email, data.phoneNumber]
                .where((s) => s.isNotEmpty)
                .join(' | '),
            style: TextStyle(fontSize: _fs(12), color: _accent),
          ),
          if (data.address.isNotEmpty)
            Text(data.address,
                style: TextStyle(
                    fontSize: _fs(11), color: Colors.grey[600])),
          const SizedBox(height: 28),

          if (data.showEducation && data.education.isNotEmpty) ...[
            _buildMinimalSection(
              'Education',
              data.education
                  .map((e) => [
                        '${e.degree}, ${e.institution}${e.duration.isNotEmpty ? " (${e.duration})" : ""}',
                        if (e.gpa.isNotEmpty) "GPA: ${e.gpa}",
                        ...e.points
                      ].join('\n'))
                  .toList(),
            ),
            const SizedBox(height: 20),
          ],

          if (data.showExperience && data.workExperience.isNotEmpty) ...[
            _buildMinimalSection(
              'Experience',
              data.workExperience
                  .map((w) => [
                        '${w.position}, ${w.company}${w.duration.isNotEmpty ? " (${w.duration})" : ""}',
                        ...w.points
                      ].join('\n'))
                  .toList(),
            ),
            const SizedBox(height: 20),
          ],

          if (data.showSkills && data.skills.isNotEmpty) ...[
            _buildMinimalSection('Skills', [data.skills.join(', ')]),
            const SizedBox(height: 20),
          ],

          if (data.showProjects && data.projects.isNotEmpty) ...[
            _buildMinimalSection(
              'Projects',
              data.projects
                  .map((p) => [
                        '${p.title}${p.link.isNotEmpty ? " (${p.link})" : ""}',
                        ...p.points
                      ].join('\n'))
                  .toList(),
            ),
            const SizedBox(height: 20),
          ],

          // ── QR Code ────────────────────────────────────────────────────
          if (data.showQrCode && data.qrLink.isNotEmpty)
            Row(
              children: [
                QrImageView(
                  data: data.qrLink,
                  size: 56,
                  backgroundColor: Colors.white,
                  eyeStyle:
                      QrEyeStyle(eyeShape: QrEyeShape.square, color: _accent),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(data.qrLink,
                      style: TextStyle(
                          fontSize: _fs(9), color: Colors.grey[500])),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildMinimalSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: _fs(13),
            letterSpacing: 1.2,
            color: _accent,
          ),
        ),
        Divider(color: _accent.withAlpha(60), height: 16),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: BulletList(
                items: item.split('\n'),
                fontSize: _fs(12),
                color: Colors.black87,
              ),
            )),
      ],
    );
  }
}
