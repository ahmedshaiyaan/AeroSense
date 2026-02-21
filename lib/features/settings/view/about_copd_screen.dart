import 'package:flutter/material.dart';

class AboutCopdScreen extends StatelessWidget {
  const AboutCopdScreen({Key? key}) : super(key: key);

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
          "About COPD",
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
            "What is COPD?",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Chronic Obstructive Pulmonary Disease (COPD) is a long-term lung condition "
            "that makes breathing difficult. It usually develops slowly over time and "
            "is often caused by smoking, air pollution, or long-term exposure to harmful gases.",
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 18),

          Text(
            "Common Symptoms",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),

          _Bullet(text: "Shortness of breath (especially during activity)"),
          _Bullet(text: "Chronic cough"),
          _Bullet(text: "Wheezing"),
          _Bullet(text: "Chest tightness"),
          _Bullet(text: "Frequent respiratory infections"),
          SizedBox(height: 18),

          Text(
            "Prevention Tips",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 10),
          _Bullet(text: "Avoid smoking and second-hand smoke"),
          _Bullet(text: "Reduce exposure to air pollution"),
          _Bullet(text: "Practice breathing exercises regularly"),
          _Bullet(text: "Maintain a healthy lifestyle"),
          SizedBox(height: 22),

          Text(
            "Disclaimer",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 8),
          Text(
            "This application is intended for awareness and support only. "
            "It does not replace medical diagnosis or professional healthcare advice.",
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF2C3E50),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
