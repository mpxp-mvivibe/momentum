import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class HealthStatus {
  final bool isOnline;
  final int responseTimeMs;
  final String lastCheckedTime;

  HealthStatus({
    required this.isOnline,
    required this.responseTimeMs,
    required this.lastCheckedTime,
  });
}

class HealthService {
  Future<HealthStatus> checkHealth() async {
    final stopwatch = Stopwatch()..start();
    try {
      final response = await http.get(Uri.parse('https://mvivibe.fr')).timeout(const Duration(seconds: 5));
      stopwatch.stop();
      final isOnline = response.statusCode >= 200 && response.statusCode < 400;
      return HealthStatus(
        isOnline: isOnline,
        responseTimeMs: stopwatch.elapsedMilliseconds,
        lastCheckedTime: DateFormat('HH:mm:ss').format(DateTime.now()),
      );
    } catch (_) {
      stopwatch.stop();
      return HealthStatus(
        isOnline: false,
        responseTimeMs: stopwatch.elapsedMilliseconds,
        lastCheckedTime: DateFormat('HH:mm:ss').format(DateTime.now()),
      );
    }
  }
}
