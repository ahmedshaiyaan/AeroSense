import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({Key? key}) : super(key: key);

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _questionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _questionController.dispose();
    super.dispose();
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

          /// Blur circles (same as login/settings)
          Positioned(top: -120, left: -100, child: _buildBlurredCircle(size: 300)),
          Positioned(top: 150, right: -100, child: _buildBlurredCircle(size: 240)),
          Positioned(bottom: 100, left: -80, child: _buildBlurredCircle(size: 250)),
          Positioned(bottom: -100, right: -60, child: _buildBlurredCircle(size: 300)),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// =======================
                  /// HEADER
                  /// =======================
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF0F1D2E)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Support",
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

                  const SizedBox(height: 18),

                  /// =======================
                  /// DESCRIPTION
                  /// =======================
                  const Text(
                    "Need help?",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F1D2E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Find answers to common questions below or ask us directly.",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 26),

                  /// =======================
                  /// FAQ SECTION
                  /// =======================
                  const Text(
                    "Frequently Asked Questions",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 12),

                  _faqTile(
                    question: "How do I change my password?",
                    answer:
                        "Go to Settings → Account → Change Password. A modal will open "
                        "where you can enter your current password and set a new one.",
                  ),

                  _faqTile(
                    question: "How do I change my profile details?",
                    answer:
                        "Go to Settings → Account. You can update your first name, last name "
                        "and email. Press Save Changes to update the information.",
                  ),

                  _faqTile(
                    question: "How do I use breathing exercises?",
                    answer:
                        "Open Breathing Exercises from the Home screen, select an exercise, "
                        "and press Start to begin the session. The timer will guide you through phases.",
                  ),

                  _faqTile(
                    question: "How do I view my history?",
                    answer:
                        "Open View History from the Home screen. You can select dates and check "
                        "available breathing reports and previous records.",
                  ),

                  _faqTile(
                    question: "How does COPD prediction work?",
                    answer:
                        "The COPD prediction module uses machine learning to estimate risk based on "
                        "user input. It is designed for awareness and support, not as a medical diagnosis.",
                  ),

                  const SizedBox(height: 30),

                  /// =======================
                  /// ASK QUESTION FORM
                  /// =======================
                  const Text(
                    "Ask a Question",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        _inputField(
                          controller: _nameController,
                          hintText: "Name",
                          icon: Icons.person_outline,
                          keyboardType: TextInputType.name,
                        ),
                        const SizedBox(height: 14),

                        _inputField(
                          controller: _contactController,
                          hintText: "Contact Number",
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        const SizedBox(height: 14),

                        _inputField(
                          controller: _questionController,
                          hintText: "Your Question",
                          icon: Icons.help_outline,
                          keyboardType: TextInputType.multiline,
                          maxLines: 4,
                        ),
                        const SizedBox(height: 18),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // TODO: Connect with DB later
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Submitted (UI only for now) ✅"),
                                ),
                              );

                              _nameController.clear();
                              _contactController.clear();
                              _questionController.clear();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF112E76),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Submit",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// FAQ expandable tile
  Widget _faqTile({
    required String question,
    required String answer,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          title: Text(
            question,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          iconColor: const Color(0xFF112E76),
          collapsedIconColor: Colors.black45,
          children: [
            Text(
              answer,
              style: const TextStyle(
                fontSize: 13,
                height: 1.4,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// TextField UI
  Widget _inputField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required TextInputType keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.black54),
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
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
