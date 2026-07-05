import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/contact_card.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Support'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.p24),
        child: Column(
          children: [
            const ContactCard(
              title: 'Email Us',
              content: 'Our team will respond to your email within 24 hours.',
              icon: Icons.email_rounded,
              actionLabel: 'Send Email',
              onAction: _placeholderAction,
            ),
            const SizedBox(height: 16),
            const ContactCard(
              title: 'Live Chat',
              content: 'Chat with our support executive for instant help.',
              icon: Icons.chat_rounded,
              actionLabel: 'Start Chat',
              onAction: _placeholderAction,
            ),
            const SizedBox(height: 16),
            const ContactCard(
              title: 'Call Support',
              content: 'Available from 9 AM to 6 PM (Mon-Sat).',
              icon: Icons.phone_rounded,
              actionLabel: 'Call Now',
              onAction: _placeholderAction,
            ),
          ],
        ),
      ),
    );
  }

  static void _placeholderAction() {}
}
