import os

files_to_fix = [
    'lib/features/dashboard/dashboard_screen.dart',
    'lib/features/templates/resume_live_preview_screen.dart',
    'lib/features/generation/resume_generation_screen.dart',
    'lib/features/builder/resume_builder_form_screen.dart',
    'lib/core/templates/resume_templates.dart'
]

for file_path in files_to_fix:
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Replace escaped dollar signs
    new_content = content.replace('\\${', '${')
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    print('Fixed ' + file_path)
