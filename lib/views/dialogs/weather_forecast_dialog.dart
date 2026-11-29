import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WeatherForecastDialog extends StatelessWidget {
  final String city;
  final bool isDark;

  const WeatherForecastDialog({
    required this.city,
    required this.isDark,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final days = ['Today', 'Tomorrow', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final temps = ['24°C / 16°C', '22°C / 15°C', '25°C / 17°C', '21°C / 14°C', '23°C / 16°C', '26°C / 18°C', '24°C / 17°C'];
    final conditions = ['Sunny', 'Partly Cloudy', 'Sunny', 'Rain Showers', 'Cloudy', 'Sunny', 'Clear'];
    final icons = [
      CupertinoIcons.sun_max_fill,
      CupertinoIcons.cloud_sun_fill,
      CupertinoIcons.sun_max_fill,
      CupertinoIcons.cloud_rain_fill,
      CupertinoIcons.cloud_fill,
      CupertinoIcons.sun_max_fill,
      CupertinoIcons.sun_max_fill,
    ];

    return CupertinoAlertDialog(
      title: Text('7-Day Forecast ($city)'),
      content: SizedBox(
        width: 300,
        height: 320,
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: 7,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icons[index], size: 20, color: const Color(0xFFFF9F0A)),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            days[index],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          Text(
                            conditions[index],
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    temps[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text('Close'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
