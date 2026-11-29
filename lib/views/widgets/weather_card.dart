import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../services/weather_service.dart';

class WeatherCard extends StatelessWidget {
  final String city;
  final String weatherTemp;
  final String weatherCondition;
  final bool isLoadingWeather;
  final Color bg;
  final Color borderColor;
  final Color primaryText;
  final Color secondaryText;
  final VoidCallback onRefresh;
  final VoidCallback onTap;

  const WeatherCard({
    required this.city,
    required this.weatherTemp,
    required this.weatherCondition,
    required this.isLoadingWeather,
    required this.bg,
    required this.borderColor,
    required this.primaryText,
    required this.secondaryText,
    required this.onRefresh,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final weatherIcon = WeatherService.getWeatherIcon(weatherCondition);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 0.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(weatherIcon, size: 18, color: const Color(0xFFFF9F0A)), // Apple Orange
                        const SizedBox(width: 8),
                        Text(
                          'Weather ($city)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: primaryText,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: onRefresh,
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Icon(
                          CupertinoIcons.refresh,
                          size: 16,
                          color: secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(height: 1, thickness: 0.5, color: borderColor),
                const SizedBox(height: 12),
                Expanded(
                  child: Center(
                    child: isLoadingWeather
                        ? const CupertinoActivityIndicator()
                        : FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  weatherIcon,
                                  size: 44,
                                  color: const Color(0xFFFF9F0A),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  weatherTemp,
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.w800,
                                    color: primaryText,
                                    letterSpacing: -0.8,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  weatherCondition,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: secondaryText,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
