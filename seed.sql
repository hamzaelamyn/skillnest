USE skillnest_db;

INSERT INTO categories (nom, description, date_creation) VALUES
('Web Development', 'Building modern web applications across frontend, backend, and full-stack.', '2026-01-10'),
('Data Science & AI', 'Data analysis, statistics, machine learning, and artificial intelligence.', '2026-01-15'),
('UI/UX Design', 'Usability principles, wireframing, prototyping, and design systems.', '2026-02-01'),
('Cybersecurity', 'System and network protection, vulnerability auditing, and security best practices.', '2026-02-12'),
('Digital Marketing', 'Technical SEO, paid campaigns, content marketing, and analytics.', '2026-03-01'),
('DevOps & Cloud', 'Automation, containerization, CI/CD pipelines, and cloud infrastructure.', '2026-03-18'),
('Project & Product Management', 'Agile methodologies, product discovery, roadmapping, and leadership.', '2026-04-05');

INSERT INTO courses (category_id, titre, description, formateur, niveau, langue, hours, prix, note, members, status, date_publication) VALUES 
(1, 'HTML5 & CSS3 Fundamentals', 'Learn core web page structure and modern responsive layout techniques.', 'Youssef El Mansouri', 'debutant', 'fr', 12, 0.00, 4.7, 340, 'brouillon', '2026-01-20'),
(1, 'Modern JavaScript ES6+', 'Master arrow functions, promises, async/await, and modular code.', 'Youssef El Mansouri', 'intermediaire', 'en', 20, 140.00, 4.8, 215, 'publie', '2026-02-14'),
(1, 'React Architecture & Performance', 'Advanced components, state management, rendering optimization, and testing.', 'Salma Benali', 'avance', 'en', 28, 89.00, 4.9, 128, 'publie', '2026-04-08'),
(1, 'REST APIs with Node.js & Express', 'Design, build, and secure complete RESTful backend services.', 'Youssef El Mansouri', 'intermediaire', 'fr', 18, 59.00, 0.0, 0, 'brouillon', NULL),
(2, 'Introduction to Python for Data', 'Core Python syntax and data handling basics for beginners.', 'Karim Tazi', 'debutant', 'ar', 14, 0.00, 4.6, 290, 'publie', '2026-02-25'),
(2, 'Data Analysis with Pandas & Matplotlib', 'Clean, transform, and visualize tabular datasets effectively.', 'Karim Tazi', 'intermediaire', 'en', 22, 69.00, 4.7, 174, 'publie', '2026-03-22'),
(2, 'Applied Machine Learning', 'Regression, classification, cross-validation, and model evaluation.', 'Nadia Chraibi', 'avance', 'fr', 32, 99.00, 4.9, 96, 'publie', '2026-05-11'),
(2, 'Neural Networks & Deep Learning', 'Understand multi-layer perceptrons and convolutional neural networks.', 'Nadia Chraibi', 'avance', 'en', 30, 109.00, 0.0, 0, 'brouillon', NULL),
(3, 'UI/UX Design Essentials', 'Core visual hierarchy, typography, and usability principles.', 'Lina Berrada', 'debutant', 'en', 10, 0.00, 4.5, 410, 'publie', '2026-03-09'),
(3, 'Figma & Advanced Design Systems', 'Variables, modular components, auto-layout, and system documentation.', 'Lina Berrada', 'intermediaire', 'fr', 19, 55.00, 4.8, 152, 'publie', '2026-06-03'),
(3, 'User Research & Usability Testing', 'User interview methods, test scenarios, and usability findings.', 'Lina Berrada', 'intermediaire', 'ar', 15, 180.00, 4.6, 84, 'publie', '2026-07-16'),
(4, 'Web Application Security (OWASP)', 'Identify and fix XSS, CSRF, injection flaws, and auth weaknesses.', 'Omar Alaoui', 'intermediaire', 'fr', 24, 79.00, 4.8, 163, 'publie', '2026-04-27'),
(4, 'Network Security Fundamentals', 'Protocols, firewalls, and securing home and office networks.', 'Omar Alaoui', 'debutant', 'ar', 11, 0.00, 4.4, 230, 'publie', '2026-05-19'),
(4, 'Ethical Hacking & Threat Modeling', 'Reconnaissance, vulnerability assessment, and defense strategies.', 'Mehdi Fassi', 'avance', 'en', 26, 95.00, 4.9, 77, 'publie', '2026-08-12'),
(4, 'Incident Response & Recovery', 'Detection workflows, containment steps, and post-incident recovery.', 'Mehdi Fassi', 'avance', 'fr', 20, 85.00, 0.0, 0, 'brouillon', NULL),
(5, 'Technical SEO & Content Strategy JavaScript', 'SEO audits, keyword research, and on-page search optimization.', 'Hajar Ziani', 'intermediaire', 'en', 16, 150.00, 4.6, 140, 'publie', '2026-06-21'),
(5, 'Digital Analytics & CRO', 'Track funnels, measure campaign ROI, and improve conversion rates.', 'Hajar Ziani', 'intermediaire', 'en', 14, 59.00, 4.7, 92, 'publie', '2026-09-07'),
(5, 'Social Media Marketing Basics', 'Build effective content calendars and grow audience engagement.', 'Hajar Ziani', 'debutant', 'ar', 9, 0.00, 4.3, 305, 'publie', '2026-07-29'),
(6, 'Docker for Developers', 'Images, volumes, networks, and local orchestration with Compose.', 'Mehdi Fassi', 'debutant', 'fr', 15, 0.00, 4.8, 188, 'publie', '2026-08-24'),
(6, 'CI/CD Pipelines with GitHub Actions', 'Automated testing, build artifacts, and zero-downtime deployments.', 'Salma Benali', 'intermediaire', 'en', 17, 65.00, 4.7, 115, 'publie', '2026-10-10'),
(6, 'Kubernetes in Production JavaScript', 'Pods, deployments, ingress, monitoring, and high availability.', 'Mehdi Fassi', 'avance', 'fr', 29, 120.00, 4.9, 68, 'publie', '2026-11-05'),
(6, 'Infrastructure as Code with Terraform', 'Provision cloud resources declaratively and safely.', 'Salma Benali', 'intermediaire', 'en', 21, 140.00, 0.0, 0, 'brouillon', NULL),
(7, 'Agile & Scrum in Practice', 'Roles, ceremonies, backlog refinement, and continuous improvement.', 'Nadia Chraibi', 'debutant', 'fr', 12, 0.00, 4.5, 204, 'publie', '2026-09-18'),
(7, 'Product Strategy & Roadmap Planning', 'Prioritization frameworks, OKRs, and stakeholder alignment.', 'Karim Tazi', 'intermediaire', 'en', 18, 250.00, 4.8, 110, 'publie', '2026-10-26'),
(7, 'Leading Technical & Product Teams', 'Team organization, priority setting, and performance tracking.', 'Omar Alaoui', 'avance', 'ar', 16, 100.00, 4.7, 61, 'publie', '2026-11-22');