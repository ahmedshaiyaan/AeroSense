import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:aerosense/features/settings/view/account_screen.dart';
import 'package:aerosense/features/settings/view/notification_screen.dart';
import 'package:aerosense/features/settings/view/data_privacy_screen.dart';
import 'package:aerosense/features/settings/view/app_section_screen.dart';
import 'package:aerosense/features/settings/view/support_screen.dart';
import 'package:aerosense/features/settings/view/saved_items_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sections = [
      _SettingsSectionItem(
        title: "Account",
        icon: Icons.person_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AccountScreen()),
          );
        },
      ),
      _SettingsSectionItem(
        title: "Notifications",
        icon: Icons.notifications_none_outlined,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotificationsScreen()),
          );
        },
      ),
      _SettingsSectionItem(
        title: "Data & Privacy",
        icon: Icons.privacy_tip_outlined,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DataPrivacyScreen()),
          );
        },
      ),
      _SettingsSectionItem(
        title: "Saved Items",
        icon: Icons.bookmark_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SavedItemsScreen()),
          );
        },
      ),
      _SettingsSectionItem(
        title: "Support",
        icon: Icons.help_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SupportScreen()),
          );
        },
      ),
      _SettingsSectionItem(
        title: "App",
        icon: Icons.info_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AppSectionScreen()),
          );
        },
      ),
    ];

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    final iconBoxWidth = w * 0.14;
    final dividerWidth = w * 0.75;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          /// White base
          Container(color: const Color(0xFFFFFFFF)),

          /// Same blurred circles (exact login bg style)
          Positioned(
            top: -120,
            left: -100,
            child: _buildBlurredCircle(size: 300),
          ),
          Positioned(
            top: 150,
            right: -100,
            child: _buildBlurredCircle(size: 240),
          ),
          Positioned(
            bottom: 100,
            left: -80,
            child: _buildBlurredCircle(size: 250),
          ),
          Positioned(
            bottom: -100,
            right: -60,
            child: _buildBlurredCircle(size: 300),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: 10),
              child: Column(
                children: [
                  /// =======================
                  /// HEADER ROW (ONLY BACK)
                  /// =======================
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF0F1D2E),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),

                  /// ✅ MORE TOP SPACE (to center the menu screen)
                  const SizedBox(
                    height: 4,
                  ), // 👈 bring heading up near the header

                  Center(
                    child: Text(
                      "Settings",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F1D2E),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: h * 0.08,
                  ), // 👈 keep list at same position as before
                  /// =======================
                  /// MENU LIST
                  /// =======================
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: sections.length,
                      separatorBuilder: (_, __) => Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          height: 1,
                          width: dividerWidth,
                          color: Colors.grey.shade300,
                        ),
                      ),
                      itemBuilder: (context, index) {
                        return _SettingsMenuTile(
                          item: sections[index],
                          iconBoxWidth: iconBoxWidth,
                        );
                      },
                    ),
                  ),

                  /// small bottom spacing
                  SizedBox(height: h * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Same blurred circle widget (copied from login screen)
  static Widget _buildBlurredCircle({double size = 260}) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: Opacity(
        opacity: 0.45,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Color(0xFF1D85E6),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _SettingsSectionItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _SettingsSectionItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}

class _SettingsMenuTile extends StatelessWidget {
  final _SettingsSectionItem item;
  final double iconBoxWidth;

  const _SettingsMenuTile({
    Key? key,
    required this.item,
    required this.iconBoxWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              /// LEFT ICON
              SizedBox(
                width: iconBoxWidth,
                child: Center(
                  child: Icon(
                    item.icon,
                    color: const Color(0xFF0F1D2E),
                    size: w * 0.055,
                  ),
                ),
              ),

              /// TITLE (true centered)
              Expanded(
                child: Center(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: w * 0.042,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2C3E50),
                    ),
                  ),
                ),
              ),

              /// RIGHT ARROW
              SizedBox(
                width: iconBoxWidth,
                child: const Center(
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.black45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
