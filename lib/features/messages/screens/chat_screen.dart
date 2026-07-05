import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 70,
        leading: Row(
          children: [
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              onPressed: () => context.pop(),
            ),
          ],
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.surfaceVariant,
              child: Icon(Icons.person_rounded, color: AppColors.textLight, size: 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rahul Sharma',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Online',
                  style: TextStyle(fontSize: 12, color: Colors.green.shade600, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                MessageBubble(
                  message: 'Hello! I saw your post about the lost black wallet.',
                  isMe: false,
                  time: '10:25 AM',
                ),
                MessageBubble(
                  message: 'Hi Rahul! Yes, I lost it yesterday near Connaught Place.',
                  isMe: true,
                  time: '10:26 AM',
                ),
                MessageBubble(
                  message: 'I think I found it. It has a small scratch on the corner?',
                  isMe: false,
                  time: '10:28 AM',
                ),
                MessageBubble(
                  message: 'Yes, that\'s exactly it! Where can we meet?',
                  isMe: true,
                  time: '10:30 AM',
                ),
                TypingIndicator(),
              ],
            ),
          ),
          MessageInput(
            onSend: () {},
            onAttach: () {},
          ),
        ],
      ),
    );
  }
}
