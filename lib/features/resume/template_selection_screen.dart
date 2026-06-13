import 'package:flutter/material.dart';
import 'dart:ui';
import 'create_resume_screen.dart';
import 'utils/template_renderer.dart';

class ResumeTemplate {
  final String id;
  final String title;
  final String type;
  final String category;
  final String imageUrl;

  ResumeTemplate({
    required this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.imageUrl,
  });
}

final List<ResumeTemplate> resumeTemplates = [
  ResumeTemplate(id: 'modern', title: 'Modern', type: 'Clean', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1586281380349-632531db7ed4?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'corporate', title: 'Corporate', type: 'Professional', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1616423640778-28d1b53229bd?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'minimal', title: 'Minimal', type: 'Stripped Back', category: 'Minimal', imageUrl: 'https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'academicSerif', title: 'Academic', type: 'Scholarly', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1455390582262-044cdead27d8?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'angularYellow', title: 'Angular Yellow', type: 'Bold', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1550684848-fac1c5b4e853?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'blueRibbon', title: 'Blue Ribbon', type: 'Elegant', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1497215728101-856f4ea42174?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'blueSidebar', title: 'Blue Sidebar', type: 'Organized', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'blushPink', title: 'Blush Pink', type: 'Soft', category: 'Minimal', imageUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'classicHeader', title: 'Classic Header', type: 'Traditional', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'creativePink', title: 'Creative Pink', type: 'Vibrant', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1513542789411-b6a5d4f31634?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'diagonalElegant', title: 'Diagonal Elegant', type: 'Sleek', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'elegantGrey', title: 'Elegant Grey', type: 'Subtle', category: 'Minimal', imageUrl: 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'executivePurple', title: 'Executive Purple', type: 'Bold', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'goldTop', title: 'Gold Top', type: 'Premium', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'hrBlue', title: 'HR Blue', type: 'Standard', category: 'Classic', imageUrl: 'https://images.unsplash.com/photo-1517048676732-d65af937d9d7?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'mintArchitecture', title: 'Mint Architecture', type: 'Structured', category: 'Minimal', imageUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'mustardArt', title: 'Mustard Art', type: 'Artsy', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'playfulPurple', title: 'Playful Purple', type: 'Fun', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1506806732259-39c2d0268443?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'sageProfessional', title: 'Sage Professional', type: 'Calm', category: 'Minimal', imageUrl: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'slickDark', title: 'Slick Dark', type: 'Dark Mode', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?auto=format&fit=crop&w=600&q=80'),
  ResumeTemplate(id: 'waveMarketing', title: 'Wave Marketing', type: 'Dynamic', category: 'Creative', imageUrl: 'https://images.unsplash.com/photo-1557804506-669a67965ba0?auto=format&fit=crop&w=600&q=80'),
];

class TemplateSelectionScreen extends StatefulWidget {
  const TemplateSelectionScreen({super.key});

  @override
  State<TemplateSelectionScreen> createState() => _TemplateSelectionScreenState();
}

class _TemplateSelectionScreenState extends State<TemplateSelectionScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Classic', 'Creative', 'Minimal'];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.8);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Choose Design', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Builder(
        builder: (context) {
          final filteredTemplates = _selectedCategory == 'All'
              ? resumeTemplates
              : resumeTemplates.where((t) => t.category == _selectedCategory).toList();

          return Stack(
            children: [
              // Dynamic Background (Blurred version of current template image)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Container(
                  key: ValueKey<int>(_currentPage),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(filteredTemplates.isNotEmpty 
                          ? filteredTemplates[_currentPage].imageUrl 
                          : 'https://images.unsplash.com/photo-1586281380349-632531db7ed4?auto=format&fit=crop&w=600&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.85), // Light overlay
                    ),
                  ),
                ),
              ),
              
              // Wavy Purple Header
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ClipPath(
                  clipper: WavyHeaderClipper(),
                  child: Container(
                    height: 320,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF673AB7), Color(0xFF9C27B0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Craft your',
                              style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.w300,
                                height: 1.1,
                                letterSpacing: -1,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'perfect resume.',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                                letterSpacing: -1,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Filters and Carousel
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 140),
                    // Category Filters
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final isSelected = _selectedCategory == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: FilterChip(
                              label: Text(category),
                              selected: isSelected,
                              onSelected: (bool selected) {
                                setState(() {
                                  _selectedCategory = category;
                                  _currentPage = 0;
                                  if (_pageController.hasClients) {
                                    _pageController.jumpToPage(0);
                                  }
                                });
                              },
                              backgroundColor: Colors.black.withOpacity(0.2),
                              selectedColor: Colors.white,
                              showCheckmark: false,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.deepPurple : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(color: isSelected ? Colors.white : Colors.white54),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: filteredTemplates.isEmpty 
                        ? const Center(child: Text('No templates found.', style: TextStyle(color: Colors.black)))
                        : PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        itemCount: filteredTemplates.length,
                        itemBuilder: (context, index) {
                          final template = filteredTemplates[index];
                          final bool isActive = index == _currentPage;
                          
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeOutQuint,
                            margin: EdgeInsets.only(
                              left: 12,
                              right: 12,
                              top: isActive ? 0 : 50,
                              bottom: isActive ? 40 : 90,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(36),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: isActive ? 0.25 : 0.0),
                                  blurRadius: 40,
                                  offset: const Offset(0, 20),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(36),
                              child: Material(
                                color: Colors.white,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Container(
                                      color: Colors.white,
                                      child: FittedBox(
                                        fit: BoxFit.contain,
                                        alignment: Alignment.center,
                                        child: SizedBox(
                                          width: 794,
                                          height: 1123,
                                          child: IgnorePointer(
                                            child: TemplateRenderer.getTemplateWidget(template.id, TemplateRenderer.getDummyData()),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Gradient Overlay
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withValues(alpha: 0.9),
                                          ],
                                          stops: const [0.4, 1.0],
                                        ),
                                      ),
                                    ),
                                    // Content
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Padding(
                                        padding: const EdgeInsets.all(32.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                              decoration: BoxDecoration(
                                                color: Colors.deepPurpleAccent,
                                                borderRadius: BorderRadius.circular(30),
                                              ),
                                              child: Text(
                                                template.type,
                                                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              template.title,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 32,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: -1,
                                              ),
                                            ),
                                            const SizedBox(height: 30),
                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) => CreateResumeScreen(
                                                        templateId: template.id,
                                                      ),
                                                    ),
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.black87,
                                                  padding: const EdgeInsets.symmetric(vertical: 20),
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                                  elevation: 0,
                                                ),
                                                child: const Text('Next: Fill Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class WavyHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 50);

    final firstControlPoint = Offset(size.width / 4, size.height);
    final firstEndPoint = Offset(size.width / 2, size.height - 40);
    path.quadraticBezierTo(
        firstControlPoint.dx, firstControlPoint.dy, firstEndPoint.dx, firstEndPoint.dy);

    final secondControlPoint = Offset(size.width * 3 / 4, size.height - 80);
    final secondEndPoint = Offset(size.width, size.height - 30);
    path.quadraticBezierTo(
        secondControlPoint.dx, secondControlPoint.dy, secondEndPoint.dx, secondEndPoint.dy);

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
