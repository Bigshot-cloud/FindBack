import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/route_names.dart';
import '../widgets/conversation_tile.dart';

class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Messages'),
          bottom: const TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textLight,
            tabs: [
              Tab(text: 'Inbox'),
              Tab(text: 'Archived'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildConversationList(context),
            _buildArchivedList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationList(BuildContext context) {
    return ListView(
      children: [
        ConversationTile(
          name: 'Rahul Sharma',
          lastMessage: 'I think I found your bag. Let\'s meet.',
          time: '10:30 AM',
          isUnread: true,
          isVerified: true,
          onTap: () => context.push(RouteNames.chat),
        ),
        ConversationTile(
          name: 'Priya Mehta',
          lastMessage: 'Thank you so much for your help!',
          time: 'Yesterday',
          onTap: () {},
        ),
        ConversationTile(
          name: 'Amit Verma',
          lastMessage: 'Is the item still available?',
          time: 'Monday',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildArchivedList(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.archive_outlined, size: 64, color: AppColors.textLight),
          SizedBox(height: 16),
          Text(
            'No archived messages',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
