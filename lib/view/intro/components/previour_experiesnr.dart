import 'package:flutter/material.dart';

class ExperienceCard extends StatelessWidget {
  final ExperienceModel data;

  const ExperienceCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 600;

    return Container(
      margin: EdgeInsets.only(bottom: isMobile ? 16 : 24),
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A192F),
            Color(0xFF020C1B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
        border: const Border(
          left: BorderSide(
            color: Colors.blueAccent,
            width: 4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Company Name
          Text(
            data.company,
            style: TextStyle(
              fontSize: isMobile ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          /// Designation + Duration
          Text(
            "${data.designation} • ${data.duration}",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: isMobile ? 13 : 14,
            ),
          ),

          const SizedBox(height: 14),
          Text(
            data.description,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: isMobile ? 13.5 : 14.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class ExperienceModel {
  final String company;
  final String duration;
  final String designation;
  final String description;

  ExperienceModel({
    required this.company,
    required this.duration,
    required this.designation,
    required this.description,
  });
}

final List<ExperienceModel> experienceData = [
  ExperienceModel(
    company: "Daedal Technovations Pvt. Ltd.",
    duration: "July 2024 – Present",
    designation: "Flutter Developer",
    description:
        "Worked on building and scaling Flutter applications in healthcare and education domains, including secure role-based authentication, video consultations, real-time notifications, API integrations, and performance optimization using GetX. Delivered high-performance, user-centric mobile solutions with seamless backend integration.Collaborated closely with backend and product teams to implement scalable architectures and ensure reliable data synchronization across platforms.",
  ),
  ExperienceModel(
      company: "Harsh Technology",
      duration: "January 2022 – July 2024",
      designation: "Android Developer",
      description:
          "Delivered multiple responsive cross-platform Flutter applications with pixel-perfect UI, robust REST API integrations, and secure authentication mechanisms. Implemented offline-first architectures using local and cloud databases to ensure seamless performance and data reliability. Collaborated closely with cross-functional teams including designers, QA engineers, and product managers to accelerate feature delivery, maintain code quality, and deliver scalable, high-quality user experiences across platforms."),
  ExperienceModel(
      company: "Renovision Pvt. Ltd (Wipro Third Party)",
      duration: "December 2019 – December 2021",
      designation: "Application Support Engineer",
      description:
          "Provided daily technical support to a large user base, resolving software issues through email, phone, and ticketing systems with high first-contact resolution rates. Collaborated closely with development and QA teams to identify and resolve complex technical issues, improving system stability and reducing recurring defects. Actively monitored ticketing platforms to ensure timely responses and maintain service-level commitments for critical incidents."),
];
