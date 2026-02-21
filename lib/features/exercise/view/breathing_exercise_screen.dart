import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:aerosense/features/exercise/view/breathing_session_screen.dart';

/// =======================
/// MODELS
/// =======================

class BreathingStep {
  final String phase;
  final int seconds;

  BreathingStep({
    required this.phase,
    required this.seconds,
  });

  factory BreathingStep.fromJson(Map<String, dynamic> json) {
    return BreathingStep(
      phase: json['phase'],
      seconds: json['seconds'],
    );
  }
}

class BreathingExercise {
  final int id;
  final String name;
  final String description;
  final String purpose;
  final int totalRounds;
  final List<String> howToPerform;
  final List<BreathingStep> steps;

  BreathingExercise({
    required this.id,
    required this.name,
    required this.description,
    required this.purpose,
    required this.totalRounds,
    required this.howToPerform,
    required this.steps,
  });

  factory BreathingExercise.fromJson(Map<String, dynamic> json) {
    return BreathingExercise(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? "",
      purpose: json['purpose'] ?? "",
      totalRounds: json['total_rounds'] ?? 1,
      howToPerform:
          List<String>.from(json['how_to_perform'] ?? []),
      steps: (json['steps'] as List? ?? [])
          .map((e) => BreathingStep.fromJson(e))
          .toList(),
    );
  }
}

/// =======================
/// SCREEN
/// =======================

class BreathingExercisesScreen extends StatefulWidget {
  const BreathingExercisesScreen({Key? key}) : super(key: key);

  @override
  State<BreathingExercisesScreen> createState() =>
      _BreathingExercisesScreenState();
}

class _BreathingExercisesScreenState
    extends State<BreathingExercisesScreen> {

  List<BreathingExercise> exercises = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchExercises();
  }

  Future<void> fetchExercises() async {
    try {
      final response = await http.get(
        Uri.parse("http://10.117.141.57:8000/breathing-exercises"),
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);

        setState(() {
          exercises =
              data.map((e) => BreathingExercise.fromJson(e)).toList();
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          const Text(
            "Breathing Exercises",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.black54),
                  SizedBox(width: 8),
                  Text("Search", style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: exercises.length,
                    itemBuilder: (context, index) {
                      final exercise = exercises[index];

                      return BreathingExerciseCard(
                        title: exercise.name,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BreathingSessionScreen(
                                exercise: exercise,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// =======================
/// CARD WIDGET (UNCHANGED)
/// =======================

class BreathingExerciseCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const BreathingExerciseCard({
    Key? key,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 96),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFBFDEF8),
          borderRadius: BorderRadius.circular(18),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 64,
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: const Center(child: Icon(Icons.air, size: 26)),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 32,
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.black54,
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