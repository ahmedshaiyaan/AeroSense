import 'dart:async';
import 'package:flutter/material.dart';
import 'breathing_exercise_screen.dart';
import 'package:aerosense/services/auth_services.dart';

class BreathingSessionScreen extends StatefulWidget {
  final BreathingExercise exercise;

  const BreathingSessionScreen({
    Key? key,
    required this.exercise,
  }) : super(key: key);

  @override
  State<BreathingSessionScreen> createState() =>
      _BreathingSessionScreenState();
}

class _BreathingSessionScreenState extends State<BreathingSessionScreen>
    with SingleTickerProviderStateMixin {

  Timer? _timer;
  late AnimationController _animationController;

  int _currentStepIndex = 0;
  int _currentRound = 1;
  int _remainingSeconds = 0;
  bool _isRunning = false;

  BreathingStep get _currentStep => widget.exercise.steps[_currentStepIndex];

  @override
  void initState() {
    super.initState();

    if (widget.exercise.steps.isEmpty) {
      _remainingSeconds = 0;
    } else {
      _remainingSeconds = _currentStep.seconds;
    }

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(
        seconds: widget.exercise.steps.isEmpty
            ? 1
            : _currentStep.seconds,
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  // ======================
  // TIMER CONTROL
  // ======================

  void _startSession() {
    if (widget.exercise.steps.isEmpty) return;

    setState(() => _isRunning = true);
    _animationController.forward(from: 0);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        _goToNextStep();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _pauseSession() {
    _timer?.cancel();
    _animationController.stop();
    setState(() => _isRunning = false);
  }

  void _goToNextStep() {
    _timer?.cancel();

    if (_currentStepIndex < widget.exercise.steps.length - 1) {
      _currentStepIndex++;
    } else {
      _currentStepIndex = 0;
      _currentRound++;

      if (_currentRound > widget.exercise.totalRounds) {
        _endSession();
        return;
      }
    }

    setState(() {
      _remainingSeconds = _currentStep.seconds;
    });

    _animationController.duration =
        Duration(seconds: _currentStep.seconds);
    _animationController.forward(from: 0);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        _goToNextStep();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _endSession() {
    _timer?.cancel();
    _animationController.stop();

    AuthService.markBreathingComplete(widget.exercise.name);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Session Completed 🎉"),
        content: Text(
          "You completed ${widget.exercise.name}.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // ======================
  // EXIT PROTECTION
  // ======================

  Future<bool> _confirmExit() async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Exit Session?"),
            content: const Text(
              "Your breathing session will stop if you leave.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Exit"),
              ),
            ],
          ),
        ) ??
        false;
  }

  // ======================
  // UI
  // ======================

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _confirmExit,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              if (await _confirmExit()) {
                Navigator.pop(context);
              }
            },
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// EXERCISE NAME
              Text(
                widget.exercise.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              /// PURPOSE
              Text(
                widget.exercise.purpose,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF2C3E50)),
              ),

              const SizedBox(height: 16),

              /// HOW TO PERFORM
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "How to perform",
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 12),

              ...widget.exercise.howToPerform.map(
                (step) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• ",
                          style: TextStyle(fontSize: 16)),
                      Expanded(
                        child: Text(
                          step,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// ROUND COUNTER
              Text(
                "Round $_currentRound of ${widget.exercise.totalRounds}",
                style: const TextStyle(
                    fontSize: 14, color: Colors.black54),
              ),

              const SizedBox(height: 10),

              /// PHASE
              if (widget.exercise.steps.isNotEmpty)
                Text(
                  _currentStep.phase.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const SizedBox(height: 6),

              /// TIMER
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (_, __) {
                        return CircularProgressIndicator(
                          value:
                              _isRunning ? _animationController.value : 0,
                          strokeWidth: 150,
                          backgroundColor:
                              const Color.fromARGB(255, 247, 241, 241),
                        );
                      },
                    ),
                    if (!_isRunning)
                      const Text(
                        "Press Start to Begin",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              /// COUNTDOWN
              Text(
                "${_remainingSeconds}s",
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              /// CONTROLS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _isRunning ? null : _startSession,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                    ),
                    child: const Text("Start"),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _isRunning ? _pauseSession : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                    ),
                    child: const Text("Pause"),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: _endSession,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                ),
                child: const Text("End Session"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}