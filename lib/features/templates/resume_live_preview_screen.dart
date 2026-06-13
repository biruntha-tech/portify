import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/templates/resume_template.dart';

class ResumeLivePreviewScreen extends StatefulWidget {
  final ResumeTemplate template;

  const ResumeLivePreviewScreen({super.key, required this.template});

  @override
  State<ResumeLivePreviewScreen> createState() => _ResumeLivePreviewScreenState();
}

class _ResumeLivePreviewScreenState extends State<ResumeLivePreviewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    final htmlContent = widget.template.generateHtml(
      name: 'John Doe',
      email: 'john@example.com',
      phone: '+1 555-1234',
      bio: 'Full Stack Developer with 5 years of experience building scalable applications.',
      experience: 'Senior Developer at TechCorp, Software Engineer at WebStartups',
      education: 'B.S. in Computer Science at University of Tech',
      skills: 'Flutter, Dart, Firebase, Node.js, React',
      primaryColor: '#8b5cf6',
    );

    _controller = WebViewController()
      ..setBackgroundColor(const Color(0x00000000));
    
    if (!kIsWeb) {
      _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    }
    
    _controller.loadHtmlString(htmlContent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.template.title} (Live Demo)'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
