import 'dart:io';

class ResumeData {
  String id; // unique id for saved resumes
  String resumeName; // user-given name like "Tech Resume"
  String fullName;
  String phoneNumber;
  String email;
  String address;
  File? profilePhoto;
  List<Education> education;
  List<String> skills;
  List<WorkExperience> workExperience;
  List<Project> projects;

  // Template engine settings
  int accentColorValue; // stored as int (Color.value)
  double fontSizeScale; // 0.8 – 1.4
  String qrLink; // GitHub/LinkedIn URL for QR code

  // Section toggles
  bool showEducation;
  bool showExperience;
  bool showSkills;
  bool showProjects;
  bool showQrCode;

  ResumeData({
    String? id,
    this.resumeName = 'My Resume',
    this.fullName = '',
    this.phoneNumber = '',
    this.email = '',
    this.address = '',
    this.profilePhoto,
    List<Education>? education,
    List<String>? skills,
    List<WorkExperience>? workExperience,
    List<Project>? projects,
    this.accentColorValue = 0xFF1565C0,
    this.fontSizeScale = 1.0,
    this.qrLink = '',
    this.showEducation = true,
    this.showExperience = true,
    this.showSkills = true,
    this.showProjects = true,
    this.showQrCode = false,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        education = education ?? [],
        skills = skills ?? [],
        workExperience = workExperience ?? [],
        projects = projects ?? [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'resumeName': resumeName,
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'email': email,
        'address': address,
        'profilePhotoPath': profilePhoto?.path,
        'education': education.map((e) => e.toJson()).toList(),
        'skills': skills,
        'workExperience': workExperience.map((w) => w.toJson()).toList(),
        'projects': projects.map((p) => p.toJson()).toList(),
        'accentColorValue': accentColorValue,
        'fontSizeScale': fontSizeScale,
        'qrLink': qrLink,
        'showEducation': showEducation,
        'showExperience': showExperience,
        'showSkills': showSkills,
        'showProjects': showProjects,
        'showQrCode': showQrCode,
      };

  factory ResumeData.fromJson(Map<String, dynamic> json) {
    return ResumeData(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      resumeName: json['resumeName'] ?? 'My Resume',
      fullName: json['fullName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      profilePhoto:
          json['profilePhotoPath'] != null ? File(json['profilePhotoPath']) : null,
      education: (json['education'] as List<dynamic>? ?? [])
          .map((e) => Education.fromJson(e as Map<String, dynamic>))
          .toList(),
      skills: List<String>.from(json['skills'] ?? []),
      workExperience: (json['workExperience'] as List<dynamic>? ?? [])
          .map((w) => WorkExperience.fromJson(w as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List<dynamic>? ?? [])
          .map((p) => Project.fromJson(p as Map<String, dynamic>))
          .toList(),
      accentColorValue: json['accentColorValue'] ?? 0xFF1565C0,
      fontSizeScale: (json['fontSizeScale'] ?? 1.0).toDouble(),
      qrLink: json['qrLink'] ?? '',
      showEducation: json['showEducation'] ?? true,
      showExperience: json['showExperience'] ?? true,
      showSkills: json['showSkills'] ?? true,
      showProjects: json['showProjects'] ?? true,
      showQrCode: json['showQrCode'] ?? false,
    );
  }

  /// Deep copy for editing
  ResumeData copyWith() {
    return ResumeData.fromJson(toJson());
  }

  /// Generate formatted plain-text resume for WhatsApp sharing
  String toPlainText() {
    final buf = StringBuffer();
    buf.writeln('━━━━━━━━━━━━━━━━━━━━━━');
    buf.writeln('📄 *${fullName.toUpperCase()}*');
    buf.writeln('━━━━━━━━━━━━━━━━━━━━━━\n');

    if (email.isNotEmpty || phoneNumber.isNotEmpty) {
      buf.writeln('📱 $phoneNumber');
      buf.writeln('📧 $email');
      if (address.isNotEmpty) buf.writeln('📍 $address');
      buf.writeln();
    }

    if (showEducation && education.isNotEmpty) {
      buf.writeln('🎓 *EDUCATION*');
      for (final e in education) {
        buf.writeln('  • ${e.degree} — ${e.institution}');
        if (e.duration.isNotEmpty) buf.writeln('    📅 ${e.duration}');
        for (final p in e.points) {
          buf.writeln('    ◦ $p');
        }
      }
      buf.writeln();
    }

    if (showExperience && workExperience.isNotEmpty) {
      buf.writeln('💼 *WORK EXPERIENCE*');
      for (final w in workExperience) {
        buf.writeln('  • ${w.position} at ${w.company}');
        if (w.duration.isNotEmpty) buf.writeln('    📅 ${w.duration}');
        for (final p in w.points) {
          buf.writeln('    ◦ $p');
        }
      }
      buf.writeln();
    }

    if (showSkills && skills.isNotEmpty) {
      buf.writeln('⚡ *SKILLS*');
      buf.writeln('  ${skills.join(' • ')}');
      buf.writeln();
    }

    if (showProjects && projects.isNotEmpty) {
      buf.writeln('🚀 *PROJECTS*');
      for (final p in projects) {
        buf.writeln('  • ${p.title}');
        for (final pt in p.points) {
          buf.writeln('    ◦ $pt');
        }
      }
      buf.writeln();
    }

    if (qrLink.isNotEmpty) {
      buf.writeln('🔗 $qrLink');
    }

    buf.writeln('\n_Generated by Resume Builder_');
    return buf.toString();
  }
}

class Education {
  String institution;
  String degree;
  String duration;
  String gpa;
  List<String> points;

  Education({
    this.institution = '',
    this.degree = '',
    this.duration = '',
    this.gpa = '',
    List<String>? points,
  }) : points = points ?? [];

  Map<String, dynamic> toJson() => {
        'institution': institution,
        'degree': degree,
        'duration': duration,
        'gpa': gpa,
        'points': points,
      };

  factory Education.fromJson(Map<String, dynamic> json) => Education(
        institution: json['institution'] ?? '',
        degree: json['degree'] ?? '',
        duration: json['duration'] ?? '',
        gpa: json['gpa'] ?? '',
        points: List<String>.from(json['points'] ?? []),
      );
}

class WorkExperience {
  String company;
  String position;
  String duration;
  List<String> points;

  WorkExperience({
    this.company = '',
    this.position = '',
    this.duration = '',
    List<String>? points,
  }) : points = points ?? [];

  Map<String, dynamic> toJson() => {
        'company': company,
        'position': position,
        'duration': duration,
        'points': points,
      };

  factory WorkExperience.fromJson(Map<String, dynamic> json) => WorkExperience(
        company: json['company'] ?? '',
        position: json['position'] ?? '',
        duration: json['duration'] ?? '',
        points: List<String>.from(json['points'] ?? []),
      );
}

class Project {
  String title;
  List<String> points;
  String link;

  Project({
    this.title = '',
    List<String>? points,
    this.link = '',
  }) : points = points ?? [];

  Map<String, dynamic> toJson() => {
        'title': title,
        'points': points,
        'link': link,
      };

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        title: json['title'] ?? '',
        points: List<String>.from(json['points'] ?? []),
        link: json['link'] ?? '',
      );
}

enum ResumeTemplateType { 
  modern, corporate, minimal, blueSidebar, slickDark, creativePink, classicHeader,
  hrBlue, mustardArt, playfulPurple, academicSerif, sageProfessional,
  executivePurple, angularYellow, waveMarketing, elegantGrey, blushPink,
  mintArchitecture, blueRibbon, goldTop, diagonalElegant
}
