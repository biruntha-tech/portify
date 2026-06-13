import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'dart:typed_data';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import '../../core/templates/resume_template.dart';

class ResumeGenerationScreen extends ConsumerStatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String bio;
  final String experience;
  final String education;
  final String skills;
  final String primaryColor;
  final ResumeTemplate template;

  const ResumeGenerationScreen({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.bio,
    required this.experience,
    required this.education,
    required this.skills,
    required this.primaryColor,
    required this.template,
  });

  @override
  ConsumerState<ResumeGenerationScreen> createState() => _ResumeGenerationScreenState();
}

class _ResumeGenerationScreenState extends ConsumerState<ResumeGenerationScreen> {
  String _status = 'Generating Resume...';
  double _progress = 0.3;
  Uint8List? _generatedPdfBytes;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _generatePdf());
  }

  Future<void> _generatePdf() async {
    try {
      if (!mounted) return;
      setState(() {
        _status = 'Generating HTML Template...';
        _progress = 0.5;
      });

      final htmlContent = widget.template.generateHtml(
        name: widget.name,
        email: widget.email,
        phone: widget.phone,
        bio: widget.bio,
        experience: widget.experience,
        education: widget.education,
        skills: widget.skills,
        primaryColor: widget.primaryColor,
      );

      if (!mounted) return;
      setState(() {
        _status = 'Converting to PDF...';
        _progress = 0.8;
      });

      final converter = HtmlToPdfConverter();
      final pdfBytes = await converter.convertHtmlToPdfBytes(
        html: htmlContent,
      );

      if (!mounted) return;
      if (pdfBytes == null) {
        throw Exception('Failed to generate PDF.');
      }

      setState(() {
        _generatedPdfBytes = pdfBytes;
        _status = 'Done!';
        _progress = 1.0;
      });
      
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _status = 'Error: \$e';
      });
    }
  }

  Future<void> _downloadPdf() async {
    if (_generatedPdfBytes != null) {
      await Printing.sharePdf(bytes: _generatedPdfBytes!, filename: "\${widget.name.replaceAll(' ', '_')}_Resume.pdf");
    }
  }

  Future<void> _downloadImage() async {
    if (_generatedPdfBytes != null) {
      // Render the first page of the PDF to an image
      try {
        await for (var page in Printing.raster(_generatedPdfBytes!, dpi: 300)) {
          final pngBytes = await page.toPng();
          await Printing.sharePdf(bytes: pngBytes, filename: "\${widget.name.replaceAll(' ', '_')}_Resume.png");
          break; // Just convert and share the first page
        }
      } catch (e) {
        if (mounted) {
           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to convert to image: \$e')));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Ready'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(); // Go back
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(48.0),
          child: _generatedPdfBytes == null
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 32),
                Text(
                  _status,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                LinearProgressIndicator(
                  value: _progress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 80, color: Colors.green),
                const SizedBox(height: 24),
                Text(
                  'Your Resume is Ready!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose how you want to download your resume below.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey[700]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.picture_as_pdf),
                    onPressed: _downloadPdf,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    label: const Text('Download PDF', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.image),
                    onPressed: _downloadImage,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    label: const Text('Download Image (PNG)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 32),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Back to Editor'),
                ),
              ],
          ),
        ),
      ),
    );
  }
}
