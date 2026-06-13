import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'preview_screen.dart';

import 'models/resume_model.dart';
class CreateResumeScreen extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final String? templateId;
  const CreateResumeScreen({super.key, this.initialData, this.templateId});

  @override
  State<CreateResumeScreen> createState() => _CreateResumeScreenState();
}

class _CreateResumeScreenState extends State<CreateResumeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _skillCtrl = TextEditingController();
  
  late ResumeData _resumeData;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _resumeData = ResumeData.fromJson(widget.initialData!);
      _nameCtrl.text = _resumeData.fullName;
      _phoneCtrl.text = _resumeData.phoneNumber;
      _emailCtrl.text = _resumeData.email;
      _addressCtrl.text = _resumeData.address;
    } else {
      _resumeData = ResumeData();
    }
  }

  Future<void> _pickProfilePhoto() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _resumeData.profilePhoto = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _skillCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveAndNext() async {
    if (_formKey.currentState!.validate()) {
      _resumeData.fullName = _nameCtrl.text;
      _resumeData.phoneNumber = _phoneCtrl.text;
      _resumeData.email = _emailCtrl.text;
      _resumeData.address = _addressCtrl.text;
      
      final dataMap = _resumeData.toJson();

      String? resumeTitle = widget.initialData?['title'];
      String resumeId = widget.initialData?['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      
      if (resumeTitle == null) {
        final titleController = TextEditingController();
        resumeTitle = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Save Resume'),
            content: TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Resume Name',
                hintText: 'e.g., Software Engineer 2026',
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, titleController.text),
                child: const Text('Save'),
              ),
            ],
          ),
        );
        if (resumeTitle == null || resumeTitle.isEmpty) return;
      }

      final prefs = await SharedPreferences.getInstance();
      final savedResumesStr = prefs.getStringList('saved_resumes') ?? [];
      
      final newResume = {
        ...dataMap,
        'templateId': widget.templateId ?? widget.initialData?['templateId'] ?? 'modern',
        'title': resumeTitle,
        'id': resumeId,
        'savedAt': DateTime.now().toIso8601String(),
      };
      
      int existingIndex = savedResumesStr.indexWhere((s) {
        final r = jsonDecode(s);
        return r['id'] == resumeId;
      });
      
      if (existingIndex >= 0) {
        savedResumesStr[existingIndex] = jsonEncode(newResume);
      } else {
        savedResumesStr.add(jsonEncode(newResume));
      }
      
      await prefs.setStringList('saved_resumes', savedResumesStr);

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PreviewScreen(resumeData: newResume, templateId: newResume['templateId']!)),
        );
      }
    }
  }

  // ─── Dialogs ────────────────────────────────────────────────────────────────

  void _showEducationDialog({Education? existing, int? index}) {
    final instCtrl = TextEditingController(text: existing?.institution);
    final degCtrl = TextEditingController(text: existing?.degree);
    final durCtrl = TextEditingController(text: existing?.duration);
    final gpaCtrl = TextEditingController(text: existing?.gpa);
    List<String> currentPoints = List.from(existing?.points ?? []);
    final pointCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(existing == null ? 'Add Education' : 'Edit Education',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _dialogField(instCtrl, 'Institution', Icons.school),
                    _dialogField(degCtrl, 'Degree / Course', Icons.book),
                    _dialogField(durCtrl, 'Duration (e.g. 2020–2024)', Icons.calendar_today),
                    _dialogField(gpaCtrl, 'GPA / Percentage', Icons.grade),
                    
                    // Simple points editor
                    Row(
                      children: [
                        Expanded(child: TextField(controller: pointCtrl, decoration: const InputDecoration(labelText: 'Add Description/Point'))),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            if (pointCtrl.text.isNotEmpty) {
                              setModalState(() => currentPoints.add(pointCtrl.text));
                              pointCtrl.clear();
                            }
                          },
                        )
                      ],
                    ),
                    ...currentPoints.map((p) => ListTile(
                      title: Text(p),
                      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setModalState(() => currentPoints.remove(p))),
                    )),

                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (index != null) ...[
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() => _resumeData.education.removeAt(index));
                              Navigator.pop(ctx);
                            },
                          ),
                          const Spacer(),
                        ] else
                          const Spacer(),
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final edu = Education(
                              institution: instCtrl.text,
                              degree: degCtrl.text,
                              duration: durCtrl.text,
                              gpa: gpaCtrl.text,
                              points: currentPoints,
                            );
                            setState(() {
                              if (index != null) {
                                _resumeData.education[index] = edu;
                              } else {
                                _resumeData.education.add(edu);
                              }
                            });
                            Navigator.pop(ctx);
                          },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  void _showExperienceDialog({WorkExperience? existing, int? index}) {
    final compCtrl = TextEditingController(text: existing?.company);
    final posCtrl = TextEditingController(text: existing?.position);
    final durCtrl = TextEditingController(text: existing?.duration);
    List<String> currentPoints = List.from(existing?.points ?? []);
    final pointCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(existing == null ? 'Add Work Experience' : 'Edit Work Experience',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _dialogField(compCtrl, 'Company Name', Icons.business),
                    _dialogField(posCtrl, 'Position / Role', Icons.work),
                    _dialogField(durCtrl, 'Duration', Icons.calendar_today),
                    
                    Row(
                      children: [
                        Expanded(child: TextField(controller: pointCtrl, decoration: const InputDecoration(labelText: 'Add Achievement'))),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            if (pointCtrl.text.isNotEmpty) {
                              setModalState(() => currentPoints.add(pointCtrl.text));
                              pointCtrl.clear();
                            }
                          },
                        )
                      ],
                    ),
                    ...currentPoints.map((p) => ListTile(
                      title: Text(p),
                      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setModalState(() => currentPoints.remove(p))),
                    )),

                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (index != null) ...[
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() => _resumeData.workExperience.removeAt(index));
                              Navigator.pop(ctx);
                            },
                          ),
                          const Spacer(),
                        ] else
                          const Spacer(),
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final work = WorkExperience(
                              company: compCtrl.text,
                              position: posCtrl.text,
                              duration: durCtrl.text,
                              points: currentPoints,
                            );
                            setState(() {
                              if (index != null) {
                                _resumeData.workExperience[index] = work;
                              } else {
                                _resumeData.workExperience.add(work);
                              }
                            });
                            Navigator.pop(ctx);
                          },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  void _showProjectDialog({Project? existing, int? index}) {
    final titleCtrl = TextEditingController(text: existing?.title);
    final linkCtrl = TextEditingController(text: existing?.link);
    List<String> currentPoints = List.from(existing?.points ?? []);
    final pointCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(existing == null ? 'Add Project' : 'Edit Project',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _dialogField(titleCtrl, 'Project Title', Icons.rocket_launch),
                    _dialogField(linkCtrl, 'Link (e.g. GitHub)', Icons.link),
                    
                    Row(
                      children: [
                        Expanded(child: TextField(controller: pointCtrl, decoration: const InputDecoration(labelText: 'Add Feature'))),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            if (pointCtrl.text.isNotEmpty) {
                              setModalState(() => currentPoints.add(pointCtrl.text));
                              pointCtrl.clear();
                            }
                          },
                        )
                      ],
                    ),
                    ...currentPoints.map((p) => ListTile(
                      title: Text(p),
                      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setModalState(() => currentPoints.remove(p))),
                    )),

                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (index != null) ...[
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() => _resumeData.projects.removeAt(index));
                              Navigator.pop(ctx);
                            },
                          ),
                          const Spacer(),
                        ] else
                          const Spacer(),
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final proj = Project(
                              title: titleCtrl.text,
                              link: linkCtrl.text,
                              points: currentPoints,
                            );
                            setState(() {
                              if (index != null) {
                                _resumeData.projects[index] = proj;
                              } else {
                                _resumeData.projects.add(proj);
                              }
                            });
                            Navigator.pop(ctx);
                          },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  Widget _dialogField(TextEditingController ctrl, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        ),
      ),
    );
  }

  // ─── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                children: [
                  // ── Profile Photo ──────────────────────────────────────
                  Center(
                    child: GestureDetector(
                      onTap: _pickProfilePhoto,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.deepPurple.shade100,
                            backgroundImage: _resumeData.profilePhoto != null ? FileImage(_resumeData.profilePhoto!) : null,
                            child: _resumeData.profilePhoto == null 
                                ? const Icon(Icons.person, size: 50, color: Colors.deepPurple)
                                : null,
                          ),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.deepPurple,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add_a_photo, size: 18, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Personal info ──────────────────────────────────────
                  _sectionHeader('Personal Information', Icons.person),
                  _customInputField(
                    label: 'Full Name',
                    controller: _nameCtrl,
                    icon: Icons.person,
                    validator: (v) => v == null || v.isEmpty ? 'Name is required' : null,
                  ),
                  _customInputField(
                    label: 'Phone Number',
                    controller: _phoneCtrl,
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                  ),
                  _customInputField(
                    label: 'Email Address',
                    controller: _emailCtrl,
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  _customInputField(
                    label: 'Address / Location',
                    controller: _addressCtrl,
                    icon: Icons.location_on,
                    maxLines: 2,
                  ),

                  // ── Skills ─────────────────────────────────────────────
                  _sectionHeader('Skills', Icons.star),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _skillCtrl,
                          decoration: InputDecoration(
                            labelText: 'Type a skill...',
                            prefixIcon: const Icon(Icons.star_border),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onSubmitted: (v) {
                            if (v.trim().isNotEmpty) {
                              setState(() => _resumeData.skills.add(v.trim()));
                              _skillCtrl.clear();
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (_skillCtrl.text.trim().isNotEmpty) {
                            setState(() => _resumeData.skills.add(_skillCtrl.text.trim()));
                            _skillCtrl.clear();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(14),
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _resumeData.skills.isEmpty
                      ? _emptyState(Icons.star_border, 'No Skills Added', 'Type a skill above and press Add')
                      : Column(
                          children: _resumeData.skills.map((s) => _skillItem(
                            label: s,
                            onDelete: () => setState(() => _resumeData.skills.remove(s)),
                          )).toList(),
                        ),
                  const SizedBox(height: 20),

                  // ── Education ──────────────────────────────────────────
                  _sectionHeader('Education', Icons.school, onAdd: () => _showEducationDialog()),
                  _resumeData.education.isEmpty
                      ? _emptyState(Icons.school_outlined, 'No Education Added', 'Tap + to add your educational background')
                      : ReorderableListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          onReorder: (oldIdx, newIdx) {
                            if (newIdx > oldIdx) newIdx--;
                            setState(() {
                              final item = _resumeData.education.removeAt(oldIdx);
                              _resumeData.education.insert(newIdx, item);
                            });
                          },
                          itemCount: _resumeData.education.length,
                          itemBuilder: (_, i) {
                            final e = _resumeData.education[i];
                            return _itemCard(
                              key: ValueKey('edu_$i'),
                              title: e.degree,
                              subtitle: e.institution,
                              trailing: e.duration,
                              onEdit: () => _showEducationDialog(existing: e, index: i),
                            );
                          },
                        ),
                  const SizedBox(height: 20),

                  // ── Work Experience ────────────────────────────────────
                  _sectionHeader('Work Experience', Icons.work, onAdd: () => _showExperienceDialog()),
                  _resumeData.workExperience.isEmpty
                      ? _emptyState(Icons.work_outline, 'No Experience Added', 'Tap + to add your work history')
                      : ReorderableListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          onReorder: (oldIdx, newIdx) {
                            if (newIdx > oldIdx) newIdx--;
                            setState(() {
                              final item = _resumeData.workExperience.removeAt(oldIdx);
                              _resumeData.workExperience.insert(newIdx, item);
                            });
                          },
                          itemCount: _resumeData.workExperience.length,
                          itemBuilder: (_, i) {
                            final w = _resumeData.workExperience[i];
                            return _itemCard(
                              key: ValueKey('exp_$i'),
                              title: w.position,
                              subtitle: w.company,
                              trailing: w.duration,
                              onEdit: () => _showExperienceDialog(existing: w, index: i),
                            );
                          },
                        ),
                  const SizedBox(height: 20),

                  // ── Projects ───────────────────────────────────────────
                  _sectionHeader('Projects', Icons.rocket_launch, onAdd: () => _showProjectDialog()),
                  _resumeData.projects.isEmpty
                      ? _emptyState(Icons.rocket_launch_outlined, 'No Projects Added', 'Showcase your work with key projects')
                      : ReorderableListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          onReorder: (oldIdx, newIdx) {
                            if (newIdx > oldIdx) newIdx--;
                            setState(() {
                              final item = _resumeData.projects.removeAt(oldIdx);
                              _resumeData.projects.insert(newIdx, item);
                            });
                          },
                          itemCount: _resumeData.projects.length,
                          itemBuilder: (_, i) {
                            final p = _resumeData.projects[i];
                            return _itemCard(
                              key: ValueKey('proj_$i'),
                              title: p.title,
                              subtitle: p.link,
                              trailing: '',
                              onEdit: () => _showProjectDialog(existing: p, index: i),
                            );
                          },
                        ),
                  const SizedBox(height: 32),

                  // ── Next button ────────────────────────────────────────
                  ElevatedButton(
                    onPressed: _saveAndNext,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Create & Preview', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, IconData icon, {VoidCallback? onAdd}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 20),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
          const Spacer(),
          if (onAdd != null)
            IconButton(icon: const Icon(Icons.add_circle, color: Colors.deepPurple, size: 24), onPressed: onAdd, tooltip: 'Add $title'),
        ],
      ),
    );
  }

  Widget _customInputField({required String label, required TextEditingController controller, required IconData icon, TextInputType? keyboardType, int maxLines = 1, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: validator,
      ),
    );
  }

  Widget _emptyState(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Column(
          children: [
            Icon(icon, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _itemCard({required Key key, required String title, required String subtitle, required String trailing, required VoidCallback onEdit}) {
    return Card(
      key: key,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(trailing, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
            const SizedBox(width: 4),
            IconButton(icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.deepPurple), onPressed: onEdit, tooltip: 'Edit'),
            const Icon(Icons.drag_handle, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _skillItem({required String label, required VoidCallback onDelete}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      color: Colors.deepPurple.shade50,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        leading: const Icon(Icons.star, color: Colors.deepPurple, size: 18),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        trailing: IconButton(icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red), onPressed: onDelete),
      ),
    );
  }
}
