import 'package:flutter/material.dart';

import '../../../../res/constants.dart';
import 'header_info.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: defaultPadding / 2,
        ),
        AreaInfoText(title: 'Contact', text: '9950874831'),
        AreaInfoText(title: 'Email', text: 'lokeshvaishnavjd@gmail.com'),
        // AreaInfoText(title: 'LinkedIn', text: '@hamad-anwar'),
        AreaInfoText(
          title: 'LinkedIn',
          text: '@lokesh_vaishnav',
          url: 'https://www.linkedin.com/in/lokesh-vaishnav/',
        ),
        AreaInfoText(title: 'Github', text: 'lokesh_vaishnav'),
        SizedBox(
          height: defaultPadding,
        ),
        Text(
          'Skills',
          style: TextStyle(color: Colors.white),
        ),
        SizedBox(
          height: defaultPadding,
        ),
      ],
    );
  }
}
