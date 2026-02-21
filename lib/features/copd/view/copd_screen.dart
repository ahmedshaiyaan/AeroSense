import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aerosense/services/auth_services.dart';

class CopdScreen extends StatefulWidget {
  const CopdScreen({super.key});

  @override
  State<CopdScreen> createState() => _CopdScreenState();
}

class _CopdScreenState extends State<CopdScreen> {
  final _formKey = GlobalKey<FormState>();

  final Color primaryColor = const Color(0xFF112E76);
  final Color inputFillColor = const Color(0xFFF2F2F2);

  final TextEditingController ageController = TextEditingController();
  final TextEditingController smokingHistoryController =
      TextEditingController();
  final TextEditingController stepsController = TextEditingController();
  final TextEditingController breathsController = TextEditingController();
  final TextEditingController breathHoldController = TextEditingController();

  bool isLoading = false;

  String? gender;
  String? qualityOfLife;
  String? currentlySmoking;
  String? diabetes;
  String? hypertension;
  String? _activeHintField;

  // ✅ UPDATED RESULT POPUP (GRADIENT CARD + LOGIC)
  void _showResultPopup(String result) {
    String message;
    Color resultColor;

    if (result.toLowerCase().contains("low")) {
      resultColor = Colors.green;
      message =
          "Your risk is LOW.\n\nRecommended:\n• Practice breathing exercises daily\n• Maintain healthy lifestyle\n• Visit Risks & Prevention section for more info";
    } else if (result.toLowerCase().contains("moderate")) {
      resultColor = Colors.orange;
      message =
          "MODERATE risk detected.\n\nRecommended:\n• Perform breathing exercises\n• Improve daily activity\n• Visit Breathing Exercise section";
    } else {
      resultColor = Colors.red;
      message =
          "HIGH risk detected.\n\n⚠ Please consult a doctor immediately.\n\nAlso review Risks & Prevention section.";
    }

    showGeneralDialog(
  context: context,
  barrierDismissible: true,
  barrierLabel: "Result",
  transitionDuration: const Duration(milliseconds: 400),
  pageBuilder: (_, __, ___) {
    return const SizedBox();
  },
  transitionBuilder: (context, animation, secondaryAnimation, child) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.9, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
          ),
        ),
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFDFF3FF),
                  Color(0xFFBEE3FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.health_and_safety,
                  size: 60,
                  color: resultColor,
                ),
                const SizedBox(height: 16),
                Text(
                  result.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: resultColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  message,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Close",
                    style: TextStyle(color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  },
);

  }

  @override
  Widget build(BuildContext context) {
    const double headerHeight = 200;
    const double borderRadius = 30;

    return SizedBox.expand(
      child: Stack(
        children: [
          Container(
            height: headerHeight,
            width: double.infinity,
            color: primaryColor,
            alignment: Alignment.center,
            child: SafeArea(
              bottom: false,
              child: Text(
                "AI Powered COPD Assessment",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            top: headerHeight - borderRadius,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(borderRadius)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(25),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      _buildSelectionButtons(
                        "Gender",
                        gender,
                        ["Male", "Female"],
                        (val) => setState(() => gender = val),
                      ),

                      _buildNumberField("Age", ageController),

                      _buildNumberField(
                        "Smoking History (years)",
                        smokingHistoryController,
                        helpText:
                            "Enter total years you have smoked. If never smoked, enter 0.",
                      ),

                      _buildNumberField(
                        "No. of steps (5 min)",
                        stepsController,
                        helpText:
                            "Walk normally for 5 minutes and count total steps using mobile health app.",
                      ),

                      _buildNumberField(
                        "Breaths per minute",
                        breathsController,
                        helpText:
                            "Sit calmly and count number of breaths you take in one minute.",
                      ),

                      _buildNumberField(
                        "Max Breath Hold",
                        breathHoldController,
                        helpText:
                            "Take deep breath and hold as long as possible. Enter seconds.",
                      ),

                      _buildSelectionButtons(
                        "Quality of Life",
                        qualityOfLife,
                        ["healthy", "unhealthy"],
                        (val) => setState(() => qualityOfLife = val),
                      ),

                      _buildSelectionButtons(
                        "Currently Smoking",
                        currentlySmoking,
                        ["yes", "no", "rarely"],
                        (val) => setState(() => currentlySmoking = val),
                      ),

                      _buildSelectionButtons(
                        "Diabetes",
                        diabetes,
                        ["yes", "no"],
                        (val) => setState(() => diabetes = val),
                      ),

                      _buildSelectionButtons(
                        "Hypertension",
                        hypertension,
                        ["yes", "no"],
                        (val) => setState(() => hypertension = val),
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                            ),
                          ),
                          onPressed: isLoading
                              ? null
                              : () async {
                                  if (_formKey.currentState!.validate() &&
                                      gender != null &&
                                      qualityOfLife != null &&
                                      currentlySmoking != null &&
                                      diabetes != null &&
                                      hypertension != null) {
                                    setState(() => isLoading = true);

                                    Map<String, dynamic> requestData = {
                                      "gender": gender,
                                      "age": int.parse(ageController.text),
                                      "smoking_history":
                                          int.parse(smokingHistoryController.text),
                                      "no_of_steps":
                                          int.parse(stepsController.text),
                                      "breaths_per_minute":
                                          int.parse(breathsController.text),
                                      "max_breath_hold":
                                          int.parse(breathHoldController.text),
                                      "quality_of_life": qualityOfLife,
                                      "currently_smoking": currentlySmoking,
                                      "diabetes": diabetes,
                                      "hypertension": hypertension,
                                    };

                                    String? result =
                                        await AuthService.predictCOPD(
                                            data: requestData);

                                    setState(() => isLoading = false);

                                    if (result != null) {
                                      _showResultPopup(result);
                                    }
                                  }
                                },
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  "Submit",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _buildNumberField(
  String hint,
  TextEditingController controller, {
  String? helpText,
}) {
  final bool isHintVisible = _activeHintField == hint;

  return Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: inputFillColor,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            suffixIcon: helpText != null
                ? IconButton(
                    icon: const Icon(Icons.help_outline, size: 20),
                    onPressed: () {
                      setState(() {
                        if (_activeHintField == hint) {
                          _activeHintField = null;
                        } else {
                          _activeHintField = hint;
                        }
                      });
                    },
                  )
                : null,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Required field";
            }
            return null;
          },
        ),

        // ✅ Animated Hint Box
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          crossFadeState: isHintVisible
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          firstChild: Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              helpText ?? "",
              style: GoogleFonts.inter(
                fontSize: 13,
                color: Colors.black87,
              ),
            ),
          ),
          secondChild: const SizedBox.shrink(),
        ),
      ],
    ),
  );
}


  Widget _buildSelectionButtons(
    String title,
    String? selectedValue,
    List<String> options,
    Function(String) onSelect,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: options.map((option) {
              final bool isSelected = selectedValue == option;

              return Expanded(
                child: GestureDetector(
                  onTap: () => onSelect(option),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? primaryColor : inputFillColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      option,
                      style: GoogleFonts.inter(
                        color:
                            isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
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
