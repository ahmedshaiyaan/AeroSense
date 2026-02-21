import 'package:flutter/material.dart';

class TermsConditionsModal extends StatefulWidget {
  const TermsConditionsModal({Key? key}) : super(key: key);

  @override
  State<TermsConditionsModal> createState() => _TermsConditionsModalState();
}

class _TermsConditionsModalState extends State<TermsConditionsModal> {
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 18,
        bottom: 18 + bottomPadding,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// handle
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Terms & Conditions",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F1D2E),
            ),
          ),

          const SizedBox(height: 16),

          /// TERMS TEXT (scrollable)
          Container(
            height: 220,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const SingleChildScrollView(
              child: Text(
                "Welcome to AeroSense.\n\n"
                "1. This application is intended for educational and awareness purposes only.\n\n"
                "2. AeroSense does NOT replace professional medical diagnosis or treatment.\n\n"
                "3. The COPD prediction results are generated using machine learning models and may not be 100% accurate.\n\n"
                "4. You are responsible for how you use the app and its information.\n\n"
                "5. We recommend consulting a qualified doctor for any serious symptoms or medical concerns.\n\n"
                "6. By using AeroSense, you agree that the app developers are not liable for medical decisions taken based on the app's output.\n\n"
                "Thank you for using AeroSense.",
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: Color(0xFF2C3E50),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          /// CHECKBOX AGREE
          CheckboxListTile(
            value: _agreed,
            onChanged: (val) {
              setState(() {
                _agreed = val ?? false;
              });
            },
            activeColor: const Color(0xFF112E76),
            title: const Text(
              "I agree to the Terms & Conditions",
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2C3E50),
              ),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),

          const SizedBox(height: 12),

          /// AGREE BUTTON (disabled until checked)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _agreed
                  ? () {
                      Navigator.pop(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF112E76),
                disabledBackgroundColor: const Color(0xFF112E76).withOpacity(0.35),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Agree",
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
    );
  }
}
