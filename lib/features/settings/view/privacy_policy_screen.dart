import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Privacy Policy",
          style: TextStyle(
            color: Color(0xFF0F1D2E),
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0F1D2E)),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        children: const [
          Text(
            "Your Privacy Matters",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),

          Text(
            "AeroSense is designed to support users in understanding COPD risk factors "
            "and practicing breathing exercises. We respect your privacy and aim to keep "
            "your information secure.",
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF2C3E50),
            ),
          ),

          SizedBox(height: 18),

          Text(
            "Information We Collect",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Currently, this app does not collect sensitive personal data automatically. "
            "Any information you enter is used only to provide predictions or guidance inside the app.",
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF2C3E50),
            ),
          ),

          SizedBox(height: 18),

          Text(
            "Data Storage",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Some data may be stored locally on your device for better user experience. "
            "When backend integration is enabled later, your data may be securely stored in a database "
            "with proper authentication and access control.",
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF2C3E50),
            ),
          ),

          SizedBox(height: 18),

          Text(
            "Contact",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "If you have questions about this privacy policy, you can contact support through the app.",
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    );
  }
}
