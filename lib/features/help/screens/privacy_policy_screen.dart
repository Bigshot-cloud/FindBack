import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Privacy Policy', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(
              'Your privacy is important to us. It is FindBack\'s policy to respect your privacy regarding any information we may collect from you across our website and mobile application.',
              style: TextStyle(height: 1.5),
            ),
            SizedBox(height: 24),
            Text('Information We Collect', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text(
              'We only ask for personal information when we truly need it to provide a service to you. We collect it by fair and lawful means, with your knowledge and consent.',
              style: TextStyle(height: 1.5),
            ),
            SizedBox(height: 24),
            Text('Data Retention', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text(
              'We only retain collected information for as long as necessary to provide you with your requested service.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
