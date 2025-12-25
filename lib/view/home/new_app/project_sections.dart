import 'package:flutter/material.dart';

class ProjectModel {
  final String title;
  final String description;
  final List<String> tech;
  final List<String>? responsibilities;

  ProjectModel({
    required this.title,
    required this.description,
    required this.tech,
    this.responsibilities,
  });
}

final List<ProjectModel> projectData = [
  ProjectModel(
    title: 'Health Care Application',
    description:
        'Nirogya is a healthcare mobile application that enables online doctor consultations.',
    tech: ['Flutter', 'Firebase', 'REST APIs.', 'GetX', 'Cloud APIs', 'WebRTC'],
    responsibilities: [
      'Built and deployed a scalable healthcare mobile application.',
      'Enabled online doctor consultations and home healthcare services.',
      'Integrated video and voice calling using WebRTC.',
      'Implemented appointment booking and scheduling system.',
      'Added real-time notifications using Firebase Cloud Messaging.',
      'Developed secure login, signup, and OTP-based authentication.',
      'Implemented role-based access for doctors and patients.',
      'Optimized API calls using GetX for faster performance.',
      'Cross-platform support for Android and iOS devices.',
    ],
  ),
  ProjectModel(
    title: 'Homeschooling Platform',
    description:
        'Alima is a homeschooling management application designed to organize learning schedules, track student progress, and manage educational activities for families.',
    tech: [
      'Firebase',
      'Razorpay',
      'REST APIs',
      'Push Notification',
      'GetX',
    ],
    responsibilities: [
      'Designed separate profiles for parents, children, and educators.',
      'Implemented personalized learning plans and schedules.',
      'Enabled progress tracking and performance monitoring.',
      'Added expense tracking and educational resource management.',
      'Developed parent-child workflows for individualized learning.',
      'Ensured secure data storage and real-time synchronization.',
      'Implemented calendar-based scheduling for classes and activities..',
      'Cross-platform support for Android and iOS devices.',
    ],
  ),
  ProjectModel(
    title: 'Travel Podcast',
    description:
        'Travel is a smart travel and driving assistant app that provides real-time, location-based audio information about nearby places while users are on the road.',
    tech: [
      'REST APIs',
      'Google Maps API',
      'Auto Place APIs',
    ],
    responsibilities: [
      'Real-time GPS-based location detection while driving.',
      'Automatic scanning of nearby places and landmarks',
      'AI-powered information retrieval for history, culture, and geography.',
      'Live GPS tracking during travel for real-time location updates.',
      'Cross-platform support for Android and iOS devices.',
      'Seamless podcast playback with driver-friendly controls.',
      'Continuous location scanning with on-demand podcast generation',
      // 'Secure login and user registration',
      'Full podcast controls: play, pause, rewind, forward, and next.'
    ],
  ),
  ProjectModel(
    title: 'Super Player Auction',
    description:
        "Super Player Auction is a real-time sports auction application designed for cricket and tournament-based player bidding. The app enables live bidding, secure payments, and smooth auction management using Flutter and real-time backend integrations.",
    tech: ['Flutter', 'REST API', 'Provider'],
    responsibilities: [
      'Enabled real-time bid updates and synchronization.',
      'Built a live player auction system for sports tournaments.',
      'Used Provider for efficient state management.',
      'Designed responsive and user-friendly bidding interface.',
      'Ensured reliable backend communication via REST APIs.',
      'Secure login and user registration',
      'Cross-platform support for Android and iOS devices.',
    ],
  ),
];

class ProjectCard extends StatelessWidget {
  final ProjectModel data;

  const ProjectCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 600;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      // margin: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      decoration: BoxDecoration(
          color: const Color(0xFF1A1F3C),
          borderRadius: BorderRadius.circular(30),
          // gradient: const LinearGradient(colors: [
          //   Colors.pinkAccent,
          //   Colors.blue,
          // ]),
          boxShadow: [
            BoxShadow(
              color: Colors.pink,
              offset: const Offset(-2, 0),
              blurRadius: 10,
            ),
            BoxShadow(
              color: Colors.blue,
              offset: const Offset(2, 0),
              blurRadius: 10,
            ),
          ]),
      margin: EdgeInsets.only(bottom: isMobile ? 16 : 24),
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      // decoration: BoxDecoration(
      //   color: const Color(0xFF1A1F3C),
      //   borderRadius: BorderRadius.circular(18),
      //   border: Border.all(color: Colors.white10),
      //   boxShadow: [
      //     BoxShadow(
      //       color: Colors.black.withOpacity(0.25),
      //       blurRadius: 12,
      //       offset: const Offset(0, 8),
      //     ),
      //   ],
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          Text(
            data.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          /// Description
          Text(
            data.description,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: isMobile ? 13.5 : 14.5,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 16),

          /// Responsibilities (optional)
          if (data.responsibilities != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: data.responsibilities!.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: Color(0xFF64FFDA),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13.5,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          // SizedBox(
          //   height: 10,
          // ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: data.tech.map((t) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF64FFDA).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  t,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64FFDA),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
