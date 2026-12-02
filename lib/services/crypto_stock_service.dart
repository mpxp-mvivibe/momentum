import 'dart:convert';
import 'package:http/http.dart' as http;

class TickerItem {
  final String symbol;
  final String name;
  final double price;
  final double changePercent;
  final List<double> sparkline;

  TickerItem({
    required this.symbol,
    required this.name,
    required this.price,
    required this.changePercent,
    required this.sparkline,
  });
}

class CryptoStockService {
  Future<List<TickerItem>> getTickers() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum,solana&vs_currencies=eur&include_24hr_change=true',
        ),
      ).timeout(const Duration(seconds: 4));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;

        double btcPrice = data['bitcoin']?['eur']?.toDouble() ?? 92450.0;
        double btcChange = data['bitcoin']?['eur_24h_change']?.toDouble() ?? 3.42;

        double ethPrice = data['ethereum']?['eur']?.toDouble() ?? 3320.5;
        double ethChange = data['ethereum']?['eur_24h_change']?.toDouble() ?? 1.15;

        double solPrice = data['solana']?['eur']?.toDouble() ?? 205.8;
        double solChange = data['solana']?['eur_24h_change']?.toDouble() ?? 5.84;

        return [
          TickerItem(
            symbol: 'BTC',
            name: 'Bitcoin',
            price: btcPrice,
            changePercent: btcChange,
            sparkline: [btcPrice * 0.98, btcPrice * 0.99, btcPrice],
          ),
          TickerItem(
            symbol: 'ETH',
            name: 'Ethereum',
            price: ethPrice,
            changePercent: ethChange,
            sparkline: [ethPrice * 0.98, ethPrice * 0.99, ethPrice],
          ),
          TickerItem(
            symbol: 'SOL',
            name: 'Solana',
            price: solPrice,
            changePercent: solChange,
            sparkline: [solPrice * 0.95, solPrice * 0.98, solPrice],
          ),
          TickerItem(
            symbol: 'NVDA',
            name: 'NVIDIA Corp.',
            price: 132.40,
            changePercent: 2.45,
            sparkline: [128, 130, 132.4],
          ),
          TickerItem(
            symbol: 'AAPL',
            name: 'Apple Inc.',
            price: 228.60,
            changePercent: 0.78,
            sparkline: [225, 227, 228.6],
          ),
          TickerItem(
            symbol: 'TSLA',
            name: 'Tesla Inc.',
            price: 212.40,
            changePercent: -1.25,
            sparkline: [218, 216, 212.4],
          ),
          TickerItem(
            symbol: 'MSFT',
            name: 'Microsoft Corp.',
            price: 412.50,
            changePercent: 0.65,
            sparkline: [408, 410, 412.5],
          ),
        ];
      }
    } catch (_) {}

    // Fallback if offline or rate-limited
    return [
      TickerItem(symbol: 'BTC', name: 'Bitcoin', price: 92450.0, changePercent: 3.42, sparkline: [89000, 91500, 92450]),
      TickerItem(symbol: 'ETH', name: 'Ethereum', price: 3320.5, changePercent: 1.15, sparkline: [3220, 3290, 3320.5]),
      TickerItem(symbol: 'SOL', name: 'Solana', price: 205.8, changePercent: 5.84, sparkline: [195, 201, 205.8]),
      TickerItem(symbol: 'NVDA', name: 'NVIDIA Corp.', price: 132.4, changePercent: 2.45, sparkline: [128, 130, 132.4]),
      TickerItem(symbol: 'AAPL', name: 'Apple Inc.', price: 228.6, changePercent: 0.78, sparkline: [225, 227, 228.6]),
      TickerItem(symbol: 'TSLA', name: 'Tesla Inc.', price: 212.4, changePercent: -1.25, sparkline: [218, 216, 212.4]),
      TickerItem(symbol: 'MSFT', name: 'Microsoft Corp.', price: 412.5, changePercent: 0.65, sparkline: [408, 410, 412.5]),
    ];
  }
}
