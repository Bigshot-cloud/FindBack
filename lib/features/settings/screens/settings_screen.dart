import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_switch.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerHighest.withAlpha(76),
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        children: [
          SettingsSection(
            title: 'Notifications',
            children: [
              SettingsSwitch(
                icon: Icons.notifications_active_outlined,
                title: 'Push Notifications',
                subtitle: 'Get alerts for item matches',
                value: settings.pushNotifications,
                onChanged: (val) => ref.read(settingsProvider.notifier).togglePushNotifications(val),
              ),
              _buildDivider(context),
              SettingsSwitch(
                icon: Icons.email_outlined,
                title: 'Email Notifications',
                subtitle: 'Weekly activity summaries',
                value: settings.emailNotifications,
                onChanged: (val) => ref.read(settingsProvider.notifier).toggleEmailNotifications(val),
              ),
            ],
          ),
          SettingsSection(
            title: 'Appearance',
            children: [
              SettingsSwitch(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                subtitle: 'Enable dark theme',
                value: settings.darkMode,
                onChanged: (val) => ref.read(settingsProvider.notifier).toggleDarkMode(val),
              ),
            ],
          ),
          SettingsSection(
            title: 'Account & Privacy',
            children: [
              SettingsTile(
                icon: Icons.lock_outline,
                title: 'Change Password',
                onTap: () {},
              ),
              _buildDivider(context),
              SettingsTile(
                icon: Icons.language_outlined,
                title: 'Language',
                trailingText: settings.language,
                onTap: () {},
              ),
              _buildDivider(context),
              SettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () {},
              ),
            ],
          ),
          SettingsSection(
            title: 'Danger Zone',
            children: [
              SettingsTile(
                icon: Icons.delete_outline,
                title: 'Delete Account',
                titleColor: colorScheme.error,
                iconColor: colorScheme.error,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      indent: 68,
      endIndent: 20,
      height: 1,
      thickness: 0.5,
      color: Theme.of(context).colorScheme.outlineVariant.withAlpha(128),
    );
  }
}
