import 'resume_template.dart';

final List<ResumeTemplate> resumeTemplatesList = [
  ResumeTemplate(
    id: 'resume_professional',
    title: 'Professional Resume',
    type: 'Clean & Corporate',
    category: 'Minimal',
    imageUrl: 'https://images.unsplash.com/photo-1586281380349-632531db7ed4?auto=format&fit=crop&w=400&q=80',
    generateHtml: ({required name, required email, required phone, required bio, required experience, required education, required skills, required primaryColor}) => '''
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${name} - Resume</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: ${primaryColor};
            --text-dark: #333333;
            --text-light: #666666;
            --bg-color: #f4f4f9;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-dark);
            margin: 0;
            padding: 2rem;
            display: flex;
            justify-content: center;
        }
        .resume-container {
            background-color: white;
            width: 100%;
            max-width: 800px;
            padding: 3rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-top: 8px solid var(--primary);
            border-radius: 8px;
        }
        .header {
            text-align: center;
            border-bottom: 2px solid #eee;
            padding-bottom: 1.5rem;
            margin-bottom: 2rem;
        }
        .header h1 {
            margin: 0;
            font-size: 2.5rem;
            color: var(--primary);
        }
        .header .contact-info {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-top: 0.5rem;
        }
        .section {
            margin-bottom: 2rem;
        }
        .section h2 {
            color: var(--primary);
            border-bottom: 1px solid #ddd;
            padding-bottom: 0.5rem;
            margin-bottom: 1rem;
            font-size: 1.3rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .item-list {
            list-style: none;
            padding: 0;
        }
        .item-list li {
            margin-bottom: 1rem;
        }
        .item-title {
            font-weight: 600;
            font-size: 1.1rem;
        }
        .item-desc {
            color: var(--text-light);
            font-size: 0.95rem;
            margin-top: 0.2rem;
        }
        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(120px, 1fr));
            gap: 10px;
        }
        .skill-tag {
            background: #eee;
            padding: 5px 10px;
            border-radius: 4px;
            text-align: center;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="resume-container">
        <div class="header">
            <h1>${name}</h1>
            <div class="contact-info">
                ${email} • ${phone}
            </div>
        </div>

        <div class="section">
            <h2>Professional Summary</h2>
            <p>${bio}</p>
        </div>

        <div class="section">
            <h2>Experience</h2>
            <ul class="item-list">
                ${experience.split(',').map((e) => '<li><div class="item-title">${e.trim()}</div><div class="item-desc">Demonstrated strong leadership and technical expertise.</div></li>').join('')}
            </ul>
        </div>

        <div class="section">
            <h2>Education</h2>
            <ul class="item-list">
                ${education.split(',').map((e) => '<li><div class="item-title">${e.trim()}</div><div class="item-desc">Completed with honors.</div></li>').join('')}
            </ul>
        </div>

        <div class="section">
            <h2>Skills</h2>
            <div class="skills-grid">
                ${skills.split(',').map((s) => '<div class="skill-tag">${s.trim()}</div>').join('')}
            </div>
        </div>
    </div>
</body>
</html>
'''
  ),
  ResumeTemplate(
    id: 'resume_creative',
    title: 'Creative Resume',
    type: 'Modern Layout',
    category: 'Creative',
    imageUrl: 'https://images.unsplash.com/photo-1542626991-cbc4e32524cc?auto=format&fit=crop&w=400&q=80',
    generateHtml: ({required name, required email, required phone, required bio, required experience, required education, required skills, required primaryColor}) => '''
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${name} - Creative Resume</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: ${primaryColor};
            --text-dark: #222;
            --text-light: #fff;
            --bg-color: #1a1a1a;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            margin: 0;
            padding: 2rem;
            display: flex;
            justify-content: center;
        }
        .resume-container {
            background-color: #2c2c2c;
            width: 100%;
            max-width: 900px;
            display: flex;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
            color: var(--text-light);
        }
        .sidebar {
            width: 35%;
            background-color: var(--primary);
            padding: 3rem 2rem;
        }
        .main-content {
            width: 65%;
            padding: 3rem 2rem;
        }
        h1 {
            margin: 0 0 0.5rem 0;
            font-size: 2.2rem;
        }
        .contact-info {
            margin-top: 2rem;
            font-size: 0.9rem;
            line-height: 1.8;
        }
        .section-title {
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 1rem;
            border-bottom: 2px solid rgba(255,255,255,0.1);
            padding-bottom: 0.5rem;
            color: var(--primary);
        }
        .sidebar .section-title {
            color: var(--text-light);
            border-bottom: 2px solid rgba(255,255,255,0.3);
            margin-top: 2rem;
        }
        .item-list {
            list-style: none;
            padding: 0;
        }
        .item-list li {
            margin-bottom: 1.5rem;
        }
        .item-title {
            font-weight: 600;
            font-size: 1.1rem;
            color: #ddd;
        }
        .skill-list {
            padding: 0;
            list-style: none;
        }
        .skill-list li {
            background: rgba(0,0,0,0.2);
            padding: 8px 12px;
            margin-bottom: 8px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="resume-container">
        <div class="sidebar">
            <h1>${name}</h1>
            <p>${bio}</p>
            
            <div class="contact-info">
                <strong>Email:</strong><br>${email}<br><br>
                <strong>Phone:</strong><br>${phone}
            </div>

            <div class="section-title">Skills</div>
            <ul class="skill-list">
                ${skills.split(',').map((s) => '<li>${s.trim()}</li>').join('')}
            </ul>
        </div>
        <div class="main-content">
            <div class="section-title">Experience</div>
            <ul class="item-list">
                ${experience.split(',').map((e) => '<li><div class="item-title">${e.trim()}</div><p>Developed key features and maintained high code quality.</p></li>').join('')}
            </ul>

            <div class="section-title">Education</div>
            <ul class="item-list">
                ${education.split(',').map((e) => '<li><div class="item-title">${e.trim()}</div><p>Achieved top grades and participated in extracurriculars.</p></li>').join('')}
            </ul>
        </div>
    </div>
</body>
</html>
'''
  ),
];
