import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:aerosense/features/settings/view/about_copd_screen.dart';
import 'package:aerosense/features/settings/view/privacy_policy_screen.dart';

class DataPrivacyScreen extends StatelessWidget {
  const DataPrivacyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final items = [
      _DataPrivacyItem(
        title: "About COPD",
        icon: Icons.info_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AboutCopdScreen()),
          );
        },
      ),
      _DataPrivacyItem(
        title: "Privacy Policy",
        icon: Icons.privacy_tip_outlined,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
          );
        },
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          /// White base
          Container(color: const Color(0xFFFFFFFF)),

          /// Blur circles (same as login/settings)
          Positioned(top: -120, left: -100, child: _buildBlurredCircle(size: 300)),
          Positioned(top: 150, right: -100, child: _buildBlurredCircle(size: 240)),
          Positioned(bottom: 100, left: -80, child: _buildBlurredCircle(size: 250)),
          Positioned(bottom: -100, right: -60, child: _buildBlurredCircle(size: 300)),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: 10),
              child: Column(
                children: [
                  /// HEADER
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF0F1D2E)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Data & Privacy",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F1D2E),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// MENU LIST
                  Expanded(
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          height: 1,
                          width: w * 0.72,
                          color: Colors.grey.shade300,
                        ),
                      ),
                      itemBuilder: (context, index) {
                        return _MenuTile(item: items[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Background circle (same code style)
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

/// Model
class _DataPrivacyItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _DataPrivacyItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}

/// Tile UI
class _MenuTile extends StatelessWidget {
  final _DataPrivacyItem item;

  const _MenuTile({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final iconBoxWidth = w * 0.14;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              SizedBox(
                width: iconBoxWidth,
                child: Center(
                  child: Icon(
                    item.icon,
                    color: const Color(0xFF0F1D2E),
                    size: 22,
                  ),
                ),
              ),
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
