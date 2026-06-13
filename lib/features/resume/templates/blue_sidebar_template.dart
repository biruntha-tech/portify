import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class BlueSidebarTemplate extends StatelessWidget {
  final ResumeData data;

  const BlueSidebarTemplate({super.key, required this.data});

  Color get _accent => Color(data.accentColorValue);
  double _fs(double base) => base * data.fontSizeScale;
  Color get _sidebarColor => const Color(0xFF1B3E5F);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Sidebar (Dark Blue) ──────────────────────────────────────
            Container(
              width: 220,
              color: _sidebarColor,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Photo
                  Center(
                    child: data.profilePhoto != null
                        ? Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: CircleAvatar(
                              radius: 65,
                              backgroundImage: FileImage(data.profilePhoto!),
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: CircleAvatar(
                              radius: 65,
                              backgroundColor: Colors.white24,
                              child: const Icon(Icons.person,
                                  size: 70, color: Colors.white70),
                            ),
                          ),
                  ),
                  const SizedBox(height: 30),

                  _sidebarSection('CONTACT'),
                  _sidebarInfo(Icons.phone, data.phoneNumber),
                  _sidebarInfo(Icons.email, data.email),
                  _sidebarInfo(Icons.location_on, data.address),
                  if (data.qrLink.isNotEmpty) _sidebarInfo(Icons.link, data.qrLink),

                  if (data.showEducation && data.education.isNotEmpty) ...[
                    const SizedBox(height: 25),
                    _sidebarSection('EDUCATION'),
                    ...data.education.map((e) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.duration,
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: _fs(10))),
                              Text(e.degree,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12)),
                              Text(e.institution,
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: _fs(10))),
                            ],
                          ),
                        )),
                  ],

                  if (data.showSkills && data.skills.isNotEmpty) ...[
                    const SizedBox(height: 25),
                    _sidebarSection('SKILLS'),
                    ...data.skills.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              Container(
                                  width: 4,
                                  height: 4,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(s,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 11)),
                              ),
                            ],
                          ),
                        )),
                  ],

                  const SizedBox(height: 20),
                  if (data.showQrCode && data.qrLink.isNotEmpty)
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: QrImageView(
                          data: data.qrLink,
                          size: 60,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ── Main Content ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.fullName.toUpperCase(),
                      style: GoogleFonts.outfit(
                        fontSize: _fs(34),
                        fontWeight: FontWeight.w800,
                        color: _sidebarColor,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      data.workExperience.isNotEmpty
                          ? data.workExperience.first.position.toUpperCase()
                          : 'PROFESSIONAL',
                      style: TextStyle(
                        fontSize: _fs(14),
                        color: Colors.grey[600],
                        letterSpacing: 4,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(height: 2, width: 50, color: _sidebarColor),
                    const SizedBox(height: 30),

                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _sectionTitle('WORK EXPERIENCE'),
                      const SizedBox(height: 15),
                      ...data.workExperience.map((w) => _buildExperienceItem(w)),
                    ],

                    if (data.showProjects && data.projects.isNotEmpty) ...[
                      const SizedBox(height: 30),
                      _sectionTitle('PROJECTS'),
                      const SizedBox(height: 15),
                      ...data.projects.map((p) => _buildProjectItem(p)),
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

  Widget _sidebarSection(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 1.5)),
        const Divider(color: Colors.white30, height: 16),
      ],
    );
  }

  Widget _sidebarInfo(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
          fontSize: _fs(18), fontWeight: FontWeight.bold, color: _sidebarColor),
    );
  }

  Widget _buildExperienceItem(WorkExperience w) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _sidebarColor,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: _sidebarColor.withOpacity(0.3),
                ),
              ),
            ],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(w.company,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13)),
                      Text(w.duration,
                          style: TextStyle(
                              color: _sidebarColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 10)),
                    ],
                  ),
                  Text(w.position,
                      style: TextStyle(
                          color: _sidebarColor.withOpacity(0.8),
                          fontSize: 12,
                          fontStyle: FontStyle.italic)),
                  const SizedBox(height: 5),
                  BulletList(
                    items: w.points,
                    fontSize: _fs(11),
                    color: Colors.black87,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectItem(Project p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          if (p.link.isNotEmpty)
            Text(p.link,
                style: TextStyle(color: Colors.blue[700], fontSize: 11)),
          const SizedBox(height: 4),
          BulletList(
            items: p.points,
            fontSize: _fs(11),
            color: Colors.black87,
          ),
        ],
      ),
    );
  }
}
