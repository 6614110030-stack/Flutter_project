import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:medpocket/injection_container.dart';
import 'package:medpocket/core/services/notification_service.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/language_cubit.dart';

const _kGreen900 = Color(0xFF0D6E4E);

void _testNotification(BuildContext context, LanguageCubit languageCubit) {
  sl<NotificationService>().showTestNotification(
    title: languageCubit.getString('app_name'),
    body: languageCubit.getString('medicine_reminder'),
  );
}

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1A15) : const Color(0xFFF8FAF9),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF0F1A15) : Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          context.read<LanguageCubit>().getString('settings'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : const Color(0xFF0F1A15),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
              height: 1,
              color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
        ),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return BlocBuilder<LanguageCubit, LanguageSetting>(
            builder: (context, languageState) {
              final languageCubit = context.read<LanguageCubit>();
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_kGreen900, Color(0xFF1A8B63)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: _kGreen900.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MedPocket User',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              languageCubit.getString('manage_account'),
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel(text: languageCubit.getString('display'), isDark: isDark),
                  const SizedBox(height: 8),
                  _SettingsCard(
                    isDark: isDark,
                    children: [
                      _ThemeTile(state: settingsState.theme, isDark: isDark, languageCubit: languageCubit),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel(text: languageCubit.getString('application'), isDark: isDark),
                  const SizedBox(height: 8),
                  _SettingsCard(
                    isDark: isDark,
                    children: [
                      _SettingsTile(
                        icon: Icons.notifications_rounded,
                        iconColor: const Color(0xFFF4A261),
                        title: languageCubit.getString('notifications'),
                        subtitle: languageCubit.getString('notifications_subtitle'),
                        isDark: isDark,
                        trailing: Switch(
                          value: settingsState.notificationSound,
                          onChanged: (val) {
                            context.read<SettingsCubit>().setNotificationSound(val);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  val ? languageCubit.getString('notifications_enabled') : languageCubit.getString('notifications_disabled'),
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                                backgroundColor: _kGreen900,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                margin: const EdgeInsets.all(16),
                              ),
                            );
                          },
                          activeColor: _kGreen900,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => _testNotification(context, languageCubit),
                            icon: const Icon(Icons.send, size: 18),
                            label: Text('ทดสอบแจ้งเตือน'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kGreen900,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const _Divider(),
                      _SettingsTile(
                        icon: Icons.language_rounded,
                        iconColor: const Color(0xFF0077B6),
                        title: languageCubit.getString('language'),
                        subtitle: languageState == LanguageSetting.thai ? languageCubit.getString('thai') : languageCubit.getString('english'),
                        isDark: isDark,
                        trailing: Icon(Icons.chevron_right_rounded,
                            color: isDark ? Colors.white30 : Colors.black26),
                        onTap: () => _showLanguageDialog(context, languageCubit),
                      ),
                      const _Divider(),
                      _SettingsTile(
                        icon: Icons.storage_rounded,
                        iconColor: const Color(0xFF7B2FBE),
                        title: languageCubit.getString('local_data'),
                        subtitle: languageCubit.getString('local_data_subtitle'),
                        isDark: isDark,
                        trailing: Icon(Icons.chevron_right_rounded,
                            color: isDark ? Colors.white30 : Colors.black26),
                        onTap: () => _showStorageDialog(context, languageCubit),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel(text: languageCubit.getString('about'), isDark: isDark),
                  const SizedBox(height: 8),
                  _SettingsCard(
                    isDark: isDark,
                    children: [
                      _SettingsTile(
                        icon: Icons.info_rounded,
                        iconColor: _kGreen900,
                        title: languageCubit.getString('version'),
                        subtitle: '1.0.0',
                        isDark: isDark,
                      ),
                      const _Divider(),
                      _SettingsTile(
                        icon: Icons.privacy_tip_rounded,
                        iconColor: const Color(0xFF37474F),
                        title: languageCubit.getString('privacy_policy'),
                        isDark: isDark,
                        trailing: Icon(Icons.chevron_right_rounded,
                            color: isDark ? Colors.white30 : Colors.black26),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

void _showStorageDialog(BuildContext context, LanguageCubit languageCubit) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
      title: Text(
        languageCubit.getString('clear_local_data'),
        style: TextStyle(color: isDark ? Colors.white : const Color(0xFF0F1A15), fontWeight: FontWeight.w700),
      ),
      content: Text(
        languageCubit.getString('clear_data_confirmation'),
        style: TextStyle(color: isDark ? Colors.white70 : const Color(0xFF6B7C74)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(languageCubit.getString('cancel'), style: TextStyle(color: isDark ? Colors.white70 : Colors.grey)),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(languageCubit.getString('data_cleared'), style: const TextStyle(fontWeight: FontWeight.w600)),
                backgroundColor: _kGreen900,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                margin: const EdgeInsets.all(16),
              ),
            );
          },
          child: Text(languageCubit.getString('confirm'), style: const TextStyle(color: Color(0xFFD32F2F))),
        ),
      ],
    ),
  );
}

void _showLanguageDialog(BuildContext context, LanguageCubit languageCubit) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
      title: Text(
        languageCubit.getString('select_language'),
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF0F1A15),
          fontWeight: FontWeight.w700,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: LanguageSetting.values.map((language) {
          final isSelected = language == languageCubit.state;
          return ListTile(
            title: Text(
              languageCubit.getLanguageDisplayName(language),
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF0F1A15),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            trailing: isSelected
                ? Icon(Icons.check_circle_rounded, color: _kGreen900)
                : null,
            onTap: () {
              languageCubit.setLanguage(language);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${languageCubit.getString('language_changed')} ${languageCubit.getLanguageDisplayName(language)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  backgroundColor: _kGreen900,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
          );
        }).toList(),
      ),
    ),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text, required this.isDark});
  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
        color: isDark ? Colors.white38 : const Color(0xFF6B7C74),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.isDark, required this.children});
  final bool isDark;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C2B23) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
      ),
      child: Column(children: children),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Divider(
      height: 1,
      color: isDark ? Colors.white10 : const Color(0xFFE5EDE9),
      indent: 56,
      endIndent: 16,
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.isDark,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final bool isDark;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tile = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(isDark ? 0.2 : 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: isDark ? Colors.white : const Color(0xFF0F1A15),
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : const Color(0xFF6B7C74),
                    ),
                  ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: tile,
      );
    }

    return tile;
  }
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({required this.state, required this.isDark, required this.languageCubit});
  final ThemeModeSetting state;
  final bool isDark;
  final LanguageCubit languageCubit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF7B2FBE).withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                  color: const Color(0xFF7B2FBE),
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                languageCubit.getString('theme'),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: isDark ? Colors.white : const Color(0xFF0F1A15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: ThemeModeSetting.values.map((mode) {
              final labels = {
                ThemeModeSetting.light: ('☀️', languageCubit.getString('theme_light')),
                ThemeModeSetting.dark: ('🌙', languageCubit.getString('theme_dark')),
                ThemeModeSetting.system: ('⚙️', languageCubit.getString('theme_system')),
              };
              final isSelected = state == mode;
              return Expanded(
                child: GestureDetector(
                  onTap: () =>
                      context.read<SettingsCubit>().setTheme(mode),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: EdgeInsets.only(
                        right: mode != ThemeModeSetting.system ? 8 : 0),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? _kGreen900
                          : (isDark ? Colors.white10 : const Color(0xFFF8FAF9)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? _kGreen900
                            : (isDark
                                ? Colors.white12
                                : const Color(0xFFE5EDE9)),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(labels[mode]!.$1,
                            style: const TextStyle(fontSize: 18)),
                        const SizedBox(height: 4),
                        Text(
                          labels[mode]!.$2,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : (isDark ? Colors.white54 : const Color(0xFF6B7C74)),
                          ),
                        ),
                      ],
                    ),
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