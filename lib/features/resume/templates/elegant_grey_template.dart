import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class ElegantGreyTemplate extends StatelessWidget {
  final ResumeData data;

  const ElegantGreyTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _bgGrey => const Color(0xFFF5F5F5);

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
              color: _bgGrey,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: data.profilePhoto != null
                        ? Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                            child: CircleAvatar(radius: 60, backgroundImage: FileImage(data.profilePhoto!)),
                          )
                        : Container(
                            height: 120, width: 120,
                            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                            child: const Icon(Icons.person, size: 60, color: Colors.grey),
                          ),
                  ),
                  const SizedBox(height: 30),
                  
                  _sidebarSection('CONTACT'),
                  _sidebarRow(Icons.phone, data.phoneNumber),
                  _sidebarRow(Icons.email, data.email),
                  _sidebarRow(Icons.location_on, data.address),
                  
                  if (data.showEducation && data.education.isNotEmpty) ...[
                    const SizedBox(height: 30),
                    _sidebarSection('EDUCATION'),
                    ...data.education.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.degree, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                          Text(e.institution, style: const TextStyle(fontSize: 10)),
                          Text(e.duration, style: TextStyle(color: Colors.grey[600], fontSize: 9)),
                        ],
                      ),
                    )),
                  ],

                  if (data.showSkills && data.skills.isNotEmpty) ...[
                    const SizedBox(height: 30),
                    _sidebarSection('SKILLS'),
                    ...data.skills.map((s) => _buildSkillBar(s)),
                  ],
                ],
              ),
            ),

            // ── Main Content (Right) ─────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.fullName.toUpperCase(),
                      style: GoogleFonts.outfit(fontSize: _fs(34), fontWeight: FontWeight.bold, letterSpacing: 2),
                    ),
                    Text(
                      data.workExperience.isNotEmpty ? data.workExperience.first.position.toUpperCase() : 'PROFESSIONAL',
                      style: TextStyle(fontSize: _fs(14), color: Colors.grey[600], letterSpacing: 3),
                    ),
                    const SizedBox(height: 40),

                    if (data.showExperience && data.workExperience.isNotEmpty) ...[
                      _mainSectionTitle('WORK EXPERIENCE'),
                      ...data.workExperience.map((w) => _buildExperience(w)),
                    ],
                    
                    const SizedBox(height: 20),
                    _mainSectionTitle('REFERENCES'),
                    Row(
                      children: [
                        _referenceItem('Estelle Darcy', 'Director / CTO'),
                        const SizedBox(width: 20),
                        _referenceItem('Harper Burns', 'Manager / CEO'),
                      ],
                    ),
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
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      margin: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
      ),
    );
  }

  Widget _sidebarRow(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 12, color: Colors.black54),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 10))),
        ],
      ),
    );
  }

  Widget _buildSkillBar(String skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill, style: const TextStyle(fontSize: 10)),
          const SizedBox(height: 2),
          Container(height: 2, width: double.infinity, color: Colors.black12, child: FractionallySizedBox(alignment: Alignment.centerLeft, widthFactor: 0.7, child: Container(color: Colors.black))),
        ],
      ),
    );
  }

  Widget _mainSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.5)),
          const Divider(thickness: 2, color: Colors.black),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(w.position.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text(w.duration, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(w.company, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
          const SizedBox(height: 8),
          BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
        ],
      ),
    );
  }

  Widget _referenceItem(String name, String role) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Text(role, style: TextStyle(color: Colors.grey[700], fontSize: 10)),
        ],
      ),
    );
  }
}
