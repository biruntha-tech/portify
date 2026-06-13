import 'package:flutter/material.dart';
import '../models/resume_model.dart';
import '../templates/academic_serif_template.dart';
import '../templates/angular_yellow_template.dart';
import '../templates/blue_ribbon_template.dart';
import '../templates/blue_sidebar_template.dart';
import '../templates/blush_pink_template.dart';
import '../templates/classic_header_template.dart';
import '../templates/corporate_template.dart';
import '../templates/creative_pink_template.dart';
import '../templates/diagonal_elegant_template.dart';
import '../templates/elegant_grey_template.dart';
import '../templates/executive_purple_template.dart';
import '../templates/gold_top_template.dart';
import '../templates/hr_blue_template.dart';
import '../templates/minimal_template.dart';
import '../templates/mint_architecture_template.dart';
import '../templates/modern_template.dart';
import '../templates/mustard_art_template.dart';
import '../templates/playful_purple_template.dart';
import '../templates/sage_professional_template.dart';
import '../templates/slick_dark_template.dart';
import '../templates/wave_marketing_template.dart';

class TemplateRenderer {
  static Widget getTemplateWidget(String templateId, ResumeData data) {
    switch (templateId) {
      case 'academicSerif': return AcademicSerifTemplate(data: data);
      case 'angularYellow': return AngularYellowTemplate(data: data);
      case 'blueRibbon': return BlueRibbonTemplate(data: data);
      case 'blueSidebar': return BlueSidebarTemplate(data: data);
      case 'blushPink': return BlushPinkTemplate(data: data);
      case 'classicHeader': return ClassicHeaderTemplate(data: data);
      case 'corporate': return CorporateTemplate(data: data);
      case 'creativePink': return CreativePinkTemplate(data: data);
      case 'diagonalElegant': return DiagonalElegantTemplate(data: data);
      case 'elegantGrey': return ElegantGreyTemplate(data: data);
      case 'executivePurple': return ExecutivePurpleTemplate(data: data);
      case 'goldTop': return GoldTopTemplate(data: data);
      case 'hrBlue': return HrBlueTemplate(data: data);
      case 'minimal': return MinimalTemplate(data: data);
      case 'mintArchitecture': return MintArchitectureTemplate(data: data);
      case 'mustardArt': return MustardArtTemplate(data: data);
      case 'playfulPurple': return PlayfulPurpleTemplate(data: data);
      case 'sageProfessional': return SageProfessionalTemplate(data: data);
      case 'slickDark': return SlickDarkTemplate(data: data);
      case 'waveMarketing': return WaveMarketingTemplate(data: data);
      case 'modern':
      default: return ModernTemplate(data: data);
    }
  }

  static ResumeData getDummyData() {
    return ResumeData(
      fullName: 'Alex Morgan',
      phoneNumber: '+1 234 567 8900',
      email: 'alex.morgan@example.com',
      address: 'San Francisco, CA',
      skills: ['Flutter', 'Dart', 'Firebase', 'UI/UX Design', 'React'],
      education: [
        Education(
          institution: 'University of Technology',
          degree: 'B.S. Computer Science',
          duration: '2016 - 2020',
          gpa: '3.8',
          points: ['Graduated with Honors', 'President of Coding Club'],
        ),
      ],
      workExperience: [
        WorkExperience(
          company: 'Tech Solutions Inc.',
          position: 'Senior Developer',
          duration: '2020 - Present',
          points: ['Led a team of 5 mobile devs', 'Increased app retention by 40%'],
        ),
      ],
      projects: [
        Project(
          title: 'Portfolio Maker App',
          link: 'github.com/alex/portfolio',
          points: ['Built a full-stack builder app', 'Over 10,000 active users'],
        )
      ],
      qrLink: 'linkedin.com/in/alexmorgan',
      showQrCode: true,
    );
  }
}
