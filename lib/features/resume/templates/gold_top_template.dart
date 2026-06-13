import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_model.dart';
import '../widgets/bullet_list.dart';

class GoldTopTemplate extends StatelessWidget {
  final ResumeData data;

  const GoldTopTemplate({super.key, required this.data});

  double _fs(double base) => base * data.fontSizeScale;
  Color get _gold => const Color(0xFFC69200);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header ─────────────────────────────────────────────────────
            Container(
              color: _gold,
              padding: const EdgeInsets.all(40),
              child: Row(
                children: [
                  data.profilePhoto != null
                      ? CircleAvatar(radius: 45, backgroundImage: FileImage(data.profilePhoto!))
                      : CircleAvatar(radius: 45, backgroundColor: Colors.white24, child: const Icon(Icons.person, size: 45, color: Colors.white)),
                  const SizedBox(width: 30),
                  Text(
                    data.fullName.toUpperCase(),
                    style: GoogleFonts.outfit(fontSize: _fs(42), fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
                  ),
                ],
              ),
            ),
            
            // Sub-header Info
            Container(
              color: const Color(0xFFF5F5F5),
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _infoItem(Icons.location_on, data.address),
                  _infoItem(Icons.phone, data.phoneNumber),
                  _infoItem(Icons.email, data.email),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSummary(),
                  const SizedBox(height: 40),
                  _buildExperience(),
                  const SizedBox(height: 40),
                  _buildSkills(),
                  const SizedBox(height: 40),
                  _buildEducation(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        Icon(icon, size: 14, color: _gold),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Highly results-driven professional with a background in efficiency and leadership. Dedicated to excellence and strategic development.",
            style: TextStyle(fontSize: _fs(12), height: 1.6, color: Colors.grey[800])),
      ],
    );
  }

  Widget _buildExperience() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Work History'),
        ...data.workExperience.map((w) => Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 120,
                child: Text(w.duration, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(w.position, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(w.company, style: TextStyle(color: Colors.grey[700], fontStyle: FontStyle.italic, fontSize: 13)),
                    const SizedBox(height: 10),
                    BulletList(items: w.points, fontSize: _fs(11), color: Colors.black87),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildSkills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Skills'),
        Wrap(
          spacing: 40,
          runSpacing: 20,
          children: data.skills.map((s) => SizedBox(
            width: 200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 8),
                Container(
                  height: 10,
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.8,
                    child: Container(color: _gold),
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildEducation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Certifications'),
        ...data.education.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Expanded(child: Text("${e.degree}, ${e.institution}", style: const TextStyle(fontSize: 12))),
            ],
          ),
        )),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _gold, letterSpacing: 1.2)),
          const Divider(thickness: 2),
        ],
      ),
    );
  }
}
