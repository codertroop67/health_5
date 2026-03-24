import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pedometer/pedometer.dart';

class PedometerProvider with ChangeNotifier {
  late Stream<StepCount> _stepCountStream;
  late Stream<PedestrianStatus> _pedestrianStatusStream;
  String _status = 'stopped';
  int _sessionSteps = 0;
  int? _initialSteps;

  double _calories = 0.0;
  double _distance = 0.0;
  Duration _duration = Duration.zero;
  Timer? _timer;
  bool _isTracking = false;

  String get status => _status;
  int get steps => _sessionSteps;
  double get calories => _calories;
  double get distance => _distance;
  Duration get duration => _duration;
  bool get isTracking => _isTracking;

  PedometerProvider() {
    _initPedometer();
  }

  void _initPedometer() {
    _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
    _pedestrianStatusStream.listen(_onPedestrianStatusChanged).onError(_onPedestrianStatusError);

    _stepCountStream = Pedometer.stepCountStream;
    _stepCountStream.listen(_onStepCount).onError(_onStepCountError);
  }

  void _onStepCount(StepCount event) {
    if (!_isTracking) return;

    if (_initialSteps == null) {
      _initialSteps = event.steps;
    }

    _sessionSteps = event.steps - _initialSteps!;
    _calculateMetrics();
    notifyListeners();
  }

  void _onPedestrianStatusChanged(PedestrianStatus event) {
    _status = event.status;
    notifyListeners();
  }

  void _onStepCountError(error) {
    print('onStepCountError: $error');
    _sessionSteps = 0;
    notifyListeners();
  }

  void _onPedestrianStatusError(error) {
    print('onPedestrianStatusError: $error');
    _status = 'not available';
    notifyListeners();
  }

  void toggleTracking() {
    _isTracking = !_isTracking;
    if (_isTracking) {
      _startTimer();
    } else {
      _initialSteps = null;
      _sessionSteps = 0;
      _stopTimer();
    }
    notifyListeners();
  }

  void _calculateMetrics() {
    _calories = _sessionSteps * 0.04;
    _distance = _sessionSteps / 2100;
  }

  void _startTimer() {
    _duration = Duration.zero;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _duration += const Duration(seconds: 1);
      notifyListeners();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  String get durationString {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(_duration.inMinutes.remainder(60));
    return "${twoDigits(_duration.inHours)}h:${twoDigitMinutes}m";
  }
}
