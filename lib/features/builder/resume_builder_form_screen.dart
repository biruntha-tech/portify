import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/templates/resume_template.dart';
import '../../core/services/github_service.dart';
import '../auth/login_screen.dart';
import '../generation/resume_generation_screen.dart';

class ResumeBuilderFormScreen extends ConsumerStatefulWidget {
  final ResumeTemplate template;
  const ResumeBuilderFormScreen({super.key, required this.template});

  @override
  ConsumerState<ResumeBuilderFormScreen> createState() => _ResumeBuilderFormScreenState();
}

class _ResumeBuilderFormScreenState extends ConsumerState<ResumeBuilderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _experienceController = TextEditingController();
  final _educationController = TextEditingController();
  final _skillsController = TextEditingController();
  
  String _selectedColor = '#3b82f6'; // Default to blue

  final List<Map<String, String>> _themeColors = [
    {'name': 'Blue', 'hex': '#3b82f6', 'color': '0xFF3B82F6'},
    {'name': 'Purple', 'hex': '#8b5cf6', 'color': '0xFF8B5CF6'},
    {'name': 'Emerald', 'hex': '#10b981', 'color': '0xFF10B981'},
    {'name': 'Rose', 'hex': '#f43f5e', 'color': '0xFFF43F5E'},
    {'name': 'Amber', 'hex': '#f59e0b', 'color': '0xFFF59E0B'},
    {'name': 'Dark', 'hex': '#222222', 'color': '0xFF222222'},
  ];

  bool _isLoadingProfile = true;

  @override
  void initState() {
    super.initState();
    _fetchGithubProfile();
  }

  Future<void> _fetchGithubProfile() async {
    final token = ref.read(githubTokenProvider);
    if (token != null && token.isNotEmpty) {
      try {
        final profile = await GithubService().getUserProfile(token);
        if (mounted) {
          setState(() {
            _nameController.text = profile['name'] ?? profile['login'] ?? '';
            _emailController.text = profile['email'] ?? '';
            _bioController.text = profile['bio'] ?? '';
          });
        }
      } catch (e) {
        debugPrint('Error fetching github profile: $e');
      }
    }
    if (mounted) {
      setState(() => _isLoadingProfile = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _experienceController.dispose();
    _educationController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Customize ${widget.template.title}'),
      ),
      body: _isLoadingProfile
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _bioController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Professional Summary',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _experienceController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Experience (Comma separated companies/roles)',
                hintText: 'Software Engineer at Google, Junior Dev at Startup',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _educationController,
              decoration: const InputDecoration(
                labelText: 'Education (Comma separated)',
                hintText: 'B.S. Computer Science, M.S. Data Science',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _skillsController,
              decoration: const InputDecoration(
                labelText: 'Skills (Comma separated)',
                hintText: 'Flutter, Dart, Firebase, UI/UX',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            const Text('Select Primary Theme Color', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _themeColors.map((colorMap) {
                final isSelected = _selectedColor == colorMap['hex'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = colorMap['hex']!),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(int.parse(colorMap['color']!)),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.deepPurple : Colors.transparent,
                        width: 3,
                      ),
                      boxShadow: isSelected
                          ? [BoxShadow(color: Color(int.parse(colorMap['color']!)).withOpacity(0.5), blurRadius: 10, spreadRadius: 2)]
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResumeGenerationScreen(
                        name: _nameController.text,
                        email: _emailController.text,
                        phone: _phoneController.text,
                        bio: _bioController.text,
                        experience: _experienceController.text,
                        education: _educationController.text,
                        skills: _skillsController.text,
                        primaryColor: _selectedColor,
                        template: widget.template,
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: const Text('Generate Resume'),
            ),
          ],
        ),
      ),
    );
  }
}
