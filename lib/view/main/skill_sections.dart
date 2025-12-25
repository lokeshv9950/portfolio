import 'package:flutter/material.dart';

class SkillCategory extends StatelessWidget {
  final String title;
  final List<String> skills;
  final IconData icon;
  final bool animate;

  const SkillCategory({
    super.key,
    required this.title,
    required this.skills,
    required this.icon,
    required this.animate,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: animate ? 1 : 0,
      duration: const Duration(milliseconds: 800),
      child: Transform.translate(
        offset: Offset(animate ? 0 : 0, animate ? 0 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                Icon(icon, color: const Color(0xFF64FFDA), size: 18),
                const SizedBox(width: 8),
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xFF64FFDA),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            /// Skills
            Wrap(
              spacing: 22,
              runSpacing: 14,
              children: skills.map((skill) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Container(
                    //   height: 2,
                    //   width: 28,
                    //   decoration: BoxDecoration(
                    //     color: const Color(0xFF64FFDA),
                    //     borderRadius: BorderRadius.circular(2),
                    //   ),
                    // ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  bool _animate = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _animate = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title

          /// Content
          isMobile
              ? Column(
                  children: _buildCategories(),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildCategories()[0]),
                    const SizedBox(width: 80),
                    Expanded(
                      child: Column(
                        children: [
                          _buildCategories()[1],
                          const SizedBox(height: 50),
                          _buildCategories()[2],
                        ],
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  List<Widget> _buildCategories() {
    return [
      SkillCategory(
        title: "Development",
        icon: Icons.settings,
        animate: _animate,
        skills: const [
          "Flutter,",
          "Dart,",
          "iOS Development (Flutter iOS, Xcode basics),",
          "Firebase,",
          "REST APIs,",
          "Google Maps,",
          "Socket.io,",
          "State Management (GetX, Provider),",
          "Push Notification,",
          "Offline-first Architecture,",
          "Play Store Publishing,",
          "Version Control,",
        ],
      ),
      SkillCategory(
        title: "Design",
        icon: Icons.design_services,
        animate: _animate,
        skills: const [
          "Figma,",
          "Canva,",
          "Photoshop,",
          "UI/UX Design,",
        ],
      ),
      SkillCategory(
        title: "Tools",
        icon: Icons.build,
        animate: _animate,
        skills: const [
          "GitHub,",
          "Bitbucket,",
          "Postman,",
          "Chrome DevTools,",
          "Android Inspector,",
        ],
      ),
    ];
  }
}
