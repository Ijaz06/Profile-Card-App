
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String email = 'a.mohamedijaz9e@gmail.com';

  static const String linkedIn =
      'https://www.linkedin.com/in/mohamed-ijaz-aa88622bb/';

  static const List<String> skills = [
    'Python',
    'Django',
    'JavaScript',
    'MySQL',
    'Flutter',
    'Machine Learning',
    'Deep Learning',
  ];

  static const Color navy = Color(0xFF172B4D);
  static const Color blue = Color(0xFF2864C5);
  static const Color background = Color(0xFFF0F4F9);
  static const Color muted = Color(0xFF64748B);
  static const Color chipBackground = Color(0xFFEAF1FB);

  Future<void> _openEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
    );

    try {
      final launched = await launchUrl(uri);

      if (!launched) {
        debugPrint('Could not open email application.');
      }
    } catch (e) {
      debugPrint('Could not open email: $e');
    }
  }

  Future<void> _openLinkedIn() async {
    final uri = Uri.parse(linkedIn);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        debugPrint('Could not open LinkedIn.');
      }
    } catch (e) {
      debugPrint('Could not open LinkedIn: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: isLandscape
            ? _buildLandscape()
            : _buildPortrait(),
      ),
    );
  }

  // SCROLLING AND CENTERING

  Widget _scrollableCentered({
    required EdgeInsets padding,
    required Widget child,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.hasBoundedHeight
            ? constraints.maxHeight
            : 0.0;

        final cardMinHeight =
            (availableHeight - padding.vertical)
                .clamp(0.0, double.infinity) * 0.9;

        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: availableHeight,
            ),
            child: Padding(
              padding: padding,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: cardMinHeight,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // PORTRAIT LAYOUT

  Widget _buildPortrait() {
    return _scrollableCentered(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          maxWidth: 520,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 40,
        ),
        decoration: _cardDecoration(radius: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _avatar(130),
            const SizedBox(height: 24),
            _name(26),
            const SizedBox(height: 12),
            _titles(),
            const SizedBox(height: 24),
            _bio(),
            const SizedBox(height: 28),
            _chips(),
            const SizedBox(height: 36),
            _emailButton(height: 60),
            const SizedBox(height: 16),
            _linkedInButton(height: 60),
          ],
        ),
      ),
    );
  }

  // LANDSCAPE LAYOUT

  Widget _buildLandscape() {
    return _scrollableCentered(
      padding: const EdgeInsets.all(12),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          maxWidth: 1000,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 28,
        ),
        decoration: _cardDecoration(radius: 28),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 600) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _avatar(110),
                  const SizedBox(height: 16),
                  _name(26),
                  const SizedBox(height: 8),
                  _titles(),
                  const SizedBox(height: 20),
                  _bio(fontSize: 16, height: 1.5),
                  const SizedBox(height: 18),
                  _chips(
                    spacing: 8,
                    runSpacing: 8,
                    compact: true,
                  ),
                  const SizedBox(height: 22),
                  _emailButton(height: 56),
                  const SizedBox(height: 12),
                  _linkedInButton(height: 56),
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _avatar(125),
                      const SizedBox(height: 18),
                      _name(28),
                      const SizedBox(height: 10),
                      _titles(),
                    ],
                  ),
                ),
                const SizedBox(width: 32),
                Expanded(
                  flex: 6,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _bio(fontSize: 16, height: 1.6),
                      const SizedBox(height: 20),
                      _chips(
                        spacing: 10,
                        runSpacing: 10,
                        compact: true,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: _emailButton(height: 58),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: _linkedInButton(height: 58),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // CARD DECORATION

  BoxDecoration _cardDecoration({
    required double radius,
  }) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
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
    );
  }

  // AVATAR

  Widget _avatar(double size) {
    return Container(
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
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: size,
              height: size,
              color: chipBackground,
              child: Icon(
                Icons.person,
                size: size * 0.6,
                color: navy,
              ),
            );
          },
        ),
      ),
    );
  }

  // NAME

  Widget _name(double fontSize) {
    return Text(
      'MOHAMED IJAZ',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
        color: navy,
      ),
    );
  }

  // TITLES

  Widget _titles() {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'AI & Data Science Student',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: muted,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'Full-Stack & Mobile App Developer',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            color: muted,
          ),
        ),
      ],
    );
  }

  // BIO

  Widget _bio({
    double fontSize = 15,
    double height = 1.7,
  }) {
    return Text(
      'AI & Data Science student interested in '
      'full-stack development, mobile applications, '
      'and building practical AI-powered solutions.',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        height: height,
        color: const Color(0xFF475569),
      ),
    );
  }

  // SKILL CHIPS

  Widget _chips({
    double spacing = 10,
    double runSpacing = 12,
    bool compact = false,
  }) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: spacing,
      runSpacing: runSpacing,
      children: skills.map((skill) {
        return Chip(
          label: Text(
            skill,
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.w600,
              fontSize: compact ? 13 : 13,
            ),
          ),
          side: BorderSide.none,
          backgroundColor: chipBackground,
          visualDensity: compact
              ? VisualDensity.compact
              : VisualDensity.standard,
          materialTapTargetSize:
              MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 8 : 12,
            vertical: compact ? 4 : 8,
          ),
        );
      }).toList(),
    );
  }

  // EMAIL BUTTON

  Widget _emailButton({
    required double height,
  }) {
    return SizedBox(
      width: double.infinity,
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
          minimumSize: Size.fromHeight(height),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  // LINKEDIN BUTTON

  Widget _linkedInButton({
    required double height,
  }) {
    return SizedBox(
      width: double.infinity,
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
          minimumSize: Size.fromHeight(height),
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
    );
  }
}
