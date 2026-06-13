import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'create_resume_screen.dart';

class SavedResumesScreen extends StatefulWidget {
  const SavedResumesScreen({super.key});

  @override
  State<SavedResumesScreen> createState() => _SavedResumesScreenState();
}

class _SavedResumesScreenState extends State<SavedResumesScreen> {
  List<Map<String, dynamic>> _savedResumes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResumes();
  }

  Future<void> _loadResumes() async {
    final prefs = await SharedPreferences.getInstance();
    final savedResumesStr = prefs.getStringList('saved_resumes') ?? [];
    
    final loaded = savedResumesStr
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    // Sort by saved date
    loaded.sort((a, b) {
      final dateA = DateTime.tryParse(a['savedAt'] ?? '') ?? DateTime.now();
      final dateB = DateTime.tryParse(b['savedAt'] ?? '') ?? DateTime.now();
      return dateB.compareTo(dateA); // Newest first
    });

    if (mounted) {
      setState(() {
        _savedResumes = loaded;
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteResume(int index) async {
    final resumeToDelete = _savedResumes[index];
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Resume?'),
        content: Text('Are you sure you want to delete "${resumeToDelete['title']}"? This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _savedResumes.removeAt(index);
      });
      
      // Save back to prefs
      final prefs = await SharedPreferences.getInstance();
      final updatedList = _savedResumes.map((e) => jsonEncode(e)).toList();
      await prefs.setStringList('saved_resumes', updatedList);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Resume deleted')));
      }
    } else {
      // Refresh to put item back if swipe was cancelled
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Saved Resumes'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : _savedResumes.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _savedResumes.length,
                  itemBuilder: (context, index) {
                    final resume = _savedResumes[index];
                    
                    final skillsCount = (resume['skills'] as List?)?.length ?? 0;
                    final expCount = (resume['experience'] as List?)?.length ?? 0;
                    final eduCount = (resume['education'] as List?)?.length ?? 0;
                    
                    return Dismissible(
                      key: Key(resume['id'] ?? index.toString()),
                      direction: DismissDirection.endToStart,
                      confirmDismiss: (direction) async {
                        await _deleteResume(index);
                        return false; // Handled manually above
                      },
                      background: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        margin: const EdgeInsets.only(bottom: 16),
                        child: const Icon(Icons.delete_outline, color: Colors.white, size: 32),
                      ),
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CreateResumeScreen(initialData: resume),
                              ),
                            ).then((_) => _loadResumes());
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        resume['title'] ?? 'Untitled Resume',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurple.shade50,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        resume['templateId']?.toString().toUpperCase() ?? 'MODERN',
                                        style: const TextStyle(
                                          color: Colors.deepPurple,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    _buildStatBadge(Icons.work, '$expCount Jobs'),
                                    const SizedBox(width: 8),
                                    _buildStatBadge(Icons.school, '$eduCount Edu'),
                                    const SizedBox(width: 8),
                                    _buildStatBadge(Icons.psychology, '$skillsCount Skills'),
                                  ],
                                ),
                                const Divider(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Saved on ${_formatDate(resume['savedAt'])}',
                                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                    ),
                                    const Icon(Icons.edit_document, color: Colors.deepPurple, size: 20),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_off_outlined, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'No saved resumes yet.',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text(
            'Create a new resume to see it here.',
            style: TextStyle(color: Colors.grey.shade500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CreateResumeScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Create New Resume'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
      ],
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return 'Unknown date';
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'Unknown date';
    }
  }
}
