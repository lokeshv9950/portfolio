import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/res/constants.dart';
import 'package:portfolio/view%20model/responsive.dart';
import 'package:portfolio/view/home/new_app/project_sections.dart';
import 'package:portfolio/view/intro/components/animated_texts_componenets.dart';
import 'package:portfolio/view/intro/components/download_button.dart';
import 'package:portfolio/view/intro/components/previour_experiesnr.dart';
import 'package:portfolio/view/main/components/connect_button.dart';
import 'package:portfolio/view/main/components/drawer/about.dart';
import 'package:portfolio/view/main/components/drawer/contact_icons.dart';
import 'package:portfolio/view/main/components/drawer/my_skill.dart';
import 'package:portfolio/view/main/components/drawer/personal_info.dart';
import 'package:portfolio/view/main/skill_sections.dart';
import 'package:portfolio/view/projects/components/title_text.dart';
import 'package:url_launcher/url_launcher.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: bgColor,
        useMaterial3: true,
        textTheme: GoogleFonts.openSansTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: Colors.white)
            .copyWith(
              bodyLarge: const TextStyle(color: bodyTextColor),
              bodyMedium: const TextStyle(color: bodyTextColor),
            ),
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({Key? key}) : super(key: key);

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      drawer: isMobile ? _buildMobileDrawer(context) : null,
      appBar: isMobile
          ? AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: bgColor,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
              leading: isMobile ? _buildDrawerIcon(context) : null,
              title: ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    end: Alignment.centerRight,
                    begin: Alignment.centerLeft,
                    colors: [Colors.pink, Colors.cyanAccent],
                  ).createShader(bounds);
                },
                child: Text(
                  'Portfolio',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Colors.white,
                    fontSize: !Responsive.isDesktop(context)
                        ? Responsive.isLargeMobile(context)
                              ? 20
                              : 30
                        : 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          : null,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _buildHeroSection(context),
                _buildAboutSection(),
                _buildSkillsSection(),
                _buildProjectsSection(),
                _buildContactSection(),
                _buildFooter(),
              ],
            ),
          ),
          if (!isMobile) _buildNavigationBar(context),
        ],
      ),
    );
  }

  Widget _buildDrawerIcon(BuildContext context) {
    return Builder(
      // 🔥 IMPORTANT
      builder: (context) => InkWell(
        onTap: () {
          Scaffold.of(context).openDrawer(); // ✅ drawer open
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black,
            boxShadow: [
              BoxShadow(
                color: Colors.pinkAccent.withOpacity(.5),
                offset: const Offset(1, 1),
                blurRadius: 6,
              ),
              BoxShadow(
                color: Colors.blue.withOpacity(.5),
                offset: const Offset(-1, -1),
                blurRadius: 6,
              ),
            ],
          ),
          child: Center(
            child: ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors: [Colors.pink, Colors.blue.shade900],
                ).createShader(bounds);
              },
              child: const Icon(Icons.menu, color: Colors.white, size: 24),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: primaryColor,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const About(),
            Container(
              color: bgColor,
              child: Padding(
                padding: EdgeInsets.all(defaultPadding / 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PersonalInfo(),
                    MySKills(),
                    Divider(),
                    _drawerItem(
                      title: 'Home',
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_homeKey);
                      },
                    ),
                    _drawerItem(
                      title: 'About',
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_aboutKey);
                      },
                    ),
                    _drawerItem(
                      title: 'Skills',
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_skillsKey);
                      },
                    ),
                    _drawerItem(
                      title: 'Projects',
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_projectsKey);
                      },
                    ),
                    _drawerItem(
                      title: 'Contact',
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_contactKey);
                      },
                    ),
                    SizedBox(height: defaultPadding),
                    ContactIcon(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({required String title, required VoidCallback onTap}) {
    return ListTile(
      title: Text(
        title,
        style: Theme.of(context).textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.white,
      ),
      onTap: onTap,
    );
  }

  Widget _buildNavigationBar(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        decoration: BoxDecoration(
          color: bgColor,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            if (MediaQuery.of(context).size.width > 768)
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// LEFT SIDE - LOGO / PORTFOLIO
                    ShaderMask(
                      shaderCallback: (bounds) {
                        return const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Colors.pink, Colors.cyanAccent],
                        ).createShader(bounds);
                      },
                      child: Text(
                        'Portfolio',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Colors.white,
                              fontSize: Responsive.isDesktop(context) ? 30 : 20,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),

                    /// RIGHT SIDE - NAV ITEMS
                    Row(
                      children: [
                        _navButton('Home', () => _scrollToSection(_homeKey)),
                        const SizedBox(width: 30),
                        _navButton('About', () => _scrollToSection(_aboutKey)),
                        const SizedBox(width: 30),
                        _navButton(
                          'Skills',
                          () => _scrollToSection(_skillsKey),
                        ),
                        const SizedBox(width: 30),
                        _navButton(
                          'Projects',
                          () => _scrollToSection(_projectsKey),
                        ),
                        const SizedBox(width: 30),
                        _navButton(
                          'Contact',
                          () => _scrollToSection(_contactKey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _navButton(String text, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width < 1024;

    return Container(
      key: _homeKey,
      height: MediaQuery.of(context).size.height,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isMobile
              ? _buildMobileHeroContent()
              : _buildDesktopHeroContent(isTablet),
        ),
      ),
    );
  }

  Widget _buildMobileHeroContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedImageContainer(width: 200, height: 200),
        const SizedBox(height: 30),
        const Text(
          "Hi, I'm",
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Lokesh Vaishnav",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "I’m a Flutter Developer passionate about building smooth, user-friendly mobile applications for Android and iOS. With strong expertise in Dart, Flutter framework, state management, REST APIs, and performance optimization, I turn ideas into high-quality cross-platform apps. Let’s create impactful digital experiences together!",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.white70, height: 1.6),
        ),
        const SizedBox(height: 30),
        Column(
          children: [
            DownloadButton(),
            const SizedBox(height: 10),
            ConnectButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopHeroContent(bool isTablet) {
    return Row(
      children: [
        // Left side - Text content
        Expanded(
          flex: isTablet ? 1 : 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hi, I'm",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Lokesh Vaishnav",
                style: TextStyle(
                  fontSize: isTablet ? 48 : 72,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                constraints: const BoxConstraints(maxWidth: 600),
                child: const Text(
                  "Flutter Developer, I design and develop user-friendly mobile applications using Flutter and Strong in Dart, Flutter framework, state management (Provider), REST APIs, UI/UX design, debugging, performance optimization, and cross-platform development.",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  DownloadButton(),
                  const SizedBox(width: 20),
                  ConnectButton(),
                ],
              ),
            ],
          ),
        ),
        if (!isTablet) const SizedBox(width: 60),
        // Right side - Profile Image
        Expanded(
          flex: isTablet ? 1 : 2,
          child: Center(
            child: AnimatedImageContainer(
              width: isTablet ? 250 : 350,
              height: isTablet ? 250 : 350,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Container(
      key: _aboutKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const TitleText(prefix: 'Work', title: 'Experience'),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 900;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        isMobile
                            ? Column(
                                children: experienceData
                                    .map((e) => ExperienceCard(data: e))
                                    .toList(),
                              )
                            : GridView.builder(
                                shrinkWrap: true,
                                itemCount: experienceData.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 24,
                                      mainAxisSpacing: 24,
                                      childAspectRatio: 1.6,
                                    ),
                                itemBuilder: (context, index) {
                                  return ExperienceCard(
                                    data: experienceData[index],
                                  );
                                },
                              ),
                      ],
                    );
                  },
                ),
              ),
              const Text(
                'With expertise in Dart, Flutter, Firebase, and modern mobile development practices, I bring ideas to life with clean, maintainable code. I focus on creating intuitive user experiences and pixel-perfect designs.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Container(
      key: _skillsKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      color: const Color(0xFF0d1128),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const TitleText(prefix: '', title: 'Skills'),
              SkillsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectsSection() {
    return Container(
      key: _projectsKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const TitleText(prefix: 'Latest', title: 'Projects'),
              const SizedBox(height: 60),
              Padding(
                padding: const EdgeInsets.all(24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 900;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        isMobile
                            ? Column(
                                children: projectData
                                    .map((e) => ProjectCard(data: e))
                                    .toList(),
                              )
                            : GridView.builder(
                                shrinkWrap: true,
                                itemCount: projectData.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 24,
                                      mainAxisSpacing: 24,
                                      childAspectRatio: 1.1,
                                    ),
                                itemBuilder: (context, index) {
                                  return ProjectCard(data: projectData[index]);
                                },
                              ),
                      ],
                    );
                  },
                ),
              ),
              const Text(
                "I have successfully delivered numerous production-ready applications. My experience includes building feature-rich projects such as Super Score (a real-time scoring application), Construction Management apps with full offline data entry and automatic sync when internet connectivity is restored, and business solutions like Ravi Sales and Jewel Disk.All applications are designed with clean, maintainable code, intuitive user experiences, and pixel-perfect UI, and are fully deployed on both Android and iOS platforms.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      color: const Color(0xFF0d1128),
      key: _contactKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
              Column(
                children: [
                  const TitleText(prefix: 'Contact', title: 'Me'),
                  const SizedBox(height: 20),
                  const Text(
                    'Have a sweet project in mind or just want to say hi? 😊 '
                    '\nFeel free to send me a message 🚀',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 20),
                  const Text(
                    'lokeshvaishnavjd@gmail.com '
                    '\n09950874831',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Uri.parse('mailto:lokeshvaishnavjd@gmail.com');
                        },
                        icon: const Icon(Icons.email_outlined),
                        label: const Text('Email Me'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF64FFDA),
                          foregroundColor: const Color(0xFF0A0E27),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          launchUrl(Uri.parse('https://wa.me/9950874831'));
                        },
                        icon: Icon(
                          FontAwesomeIcons.whatsapp,
                          color: const Color(0xFF0A0E27),
                          size: 15,
                        ),
                        label: const Text('WhatsApp'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent,
                          foregroundColor: const Color(0xFF0A0E27),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      // color: const Color(0xFF0d1128),
      child: const Center(
        child: Text(
          '© 2025 Flutter Portfolio. Built with Flutter ❤️',
          style: TextStyle(color: Colors.white60, fontSize: 14),
        ),
      ),
    );
  }
}
