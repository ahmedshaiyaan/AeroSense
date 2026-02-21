import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:aerosense/modals/shared/terms_condition_modal.dart';

class AppSectionScreen extends StatelessWidget {
  const AppSectionScreen({Key? key}) : super(key: key);

  void _openTermsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => const TermsConditionsModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          /// White base
          Container(color: const Color(0xFFFFFFFF)),

          /// Same blur circles as login/settings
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
                            "App",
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

                  /// TERMS & CONDITIONS ROW
                  _appTile(
                    title: "Terms & Conditions",
                    icon: Icons.description_outlined,
                    onTap: () => _openTermsModal(context),
                  ),

                  const SizedBox(height: 16),

                  /// APP VERSION ROW (NO TAP)
                  _appTile(
                    title: "App Version",
                    icon: Icons.info_outline,
                    trailingText: "v1.0.0",
                    onTap: null,
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _appTile({
    required String title,
    required IconData icon,
    required VoidCallback? onTap,
    String? trailingText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Row(
          children: [
            /// ICON
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: const Color(0xFF112E76)),
            ),

            const SizedBox(width: 12),

            /// TITLE
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
            ),

            /// RIGHT SIDE
            if (trailingText != null)
              Text(
                trailingText,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              )
            else
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.black45,
              ),
          ],
        ),
      ),
    );
  }

  /// Same blurred circle widget like login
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
