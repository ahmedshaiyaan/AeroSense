import 'package:flutter/material.dart';

class ReportDetailScreen extends StatelessWidget {
  final dynamic report;

  const ReportDetailScreen({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Report Detail",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "AeroSense",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 6),
              const Center(
                child: Text(
                  "AI-Powered COPD Prediction",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ),
              const Divider(height: 30),

              _buildRow("Gender", report["gender"]),
              _buildRow("Age", report["age"].toString()),
              _buildRow(
                "Smoking History",
                report["smoking_history"].toString(),
              ),
              _buildRow("Steps (5 min)", report["no_of_steps"].toString()),
              _buildRow("Breaths/min", report["breaths_per_minute"].toString()),
              _buildRow(
                "Max Breath Hold",
                report["max_breath_hold"].toString(),
              ),
              _buildRow("Quality of Life", report["quality_of_life"]),
              _buildRow("Currently Smoking", report["currently_smoking"]),
              _buildRow("Diabetes", report["diabetes"]),
              _buildRow("Hypertension", report["hypertension"]),

              const Divider(height: 30),

              _buildRow("Prediction", report["prediction_label"]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
