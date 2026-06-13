class ResumeTemplate {
  final String id;
  final String title;
  final String type;
  final String category;
  final String imageUrl;

  // The function that generates the actual HTML string
  final String Function({
    required String name,
    required String email,
    required String phone,
    required String bio,
    required String experience,
    required String education,
    required String skills,
    required String primaryColor,
  }) generateHtml;

  const ResumeTemplate({
    required this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.imageUrl,
    required this.generateHtml,
  });
}
