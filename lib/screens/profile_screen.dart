import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String email = 'a.mohamedijaz9e@gmail.com';
  static const String linkedIn =
      'https://www.linkedin.com/in/mohamed-ijaz-aa88622bb/';

  final List<String> skills = const [
    'Python',
    'Django',
    'JavaScript',
    'MySQL',
    'Flutter',
    'Machine Learning',
    'Deep Learning',
  ];

  Future<void> _openEmail() async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openLinkedIn() async {
    final uri = Uri.parse(linkedIn);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF172B4D);
    const blue = Color(0xFF2864C5);
    const background = Color(0xFFF0F4F9);
    const muted = Color(0xFF64748B);
    const chipBackground = Color(0xFFEAF1FB);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Center(
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 520),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 40,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(
                        color: const Color(0xFFE0E7F0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: navy.withValues(alpha: 0.07),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFDCE8F8),
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'avatars/avatar_2.png',
                              width: 130,
                              height: 130,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'MOHAMED IJAZ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            color: navy,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'AI & Data Science Student',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: muted,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Full-Stack & Mobile App Developer',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: muted,
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'AI & Data Science student interested in '
                          'full-stack development, mobile applications, '
                          'and building practical AI-powered solutions.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.7,
                            color: Color(0xFF475569),
                          ),
                        ),

                        const SizedBox(height: 28),

                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 12,
                          children: skills.map((skill) {
                            return Chip(
                              label: Text(
                                skill,
                                style: const TextStyle(
                                  color: navy,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              side: BorderSide.none,
                              backgroundColor: chipBackground,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 36),

                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: FilledButton.icon(
                            onPressed: _openEmail,
                            icon: const Icon(Icons.email_outlined),
                            label: const Text(
                              'Email me',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: navy,
                              foregroundColor: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: OutlinedButton.icon(
                            onPressed: _openLinkedIn,
                            icon: const Icon(Icons.link),
                            label: const Text(
                              'LinkedIn',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: blue,
                              side: const BorderSide(
                                color: Color(0xFFB8CBE8),
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
