// import 'package:flutter/material.dart';
// import '../../../../res/constants.dart';

// class AreaInfoText extends StatelessWidget {
//   const AreaInfoText({super.key, required this.title, required this.text});
//   final String title;
//   final String text;
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:  const EdgeInsets.only(bottom: defaultPadding/2),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,style: const TextStyle(color: Colors.white),),
//           Text(text),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AreaInfoText extends StatelessWidget {
  final String title;
  final String text;
  final String? url;

  const AreaInfoText({
    super.key,
    required this.title,
    required this.text,
    this.url,
  });

  Future<void> _launchUrl() async {
    if (url == null) return;
    final uri = Uri.parse(url!);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$title: ',
            style: const TextStyle(color: Colors.grey),
          ),
          GestureDetector(
            onTap: url != null ? _launchUrl : null,
            child: Text(
              text,
              style: TextStyle(
                color: url != null ? Colors.blueAccent : Colors.white,
                decoration: url != null
                    ? TextDecoration.underline
                    : TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
