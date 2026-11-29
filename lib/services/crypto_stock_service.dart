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
  List<TickerItem> getTickers() {
    return [
      TickerItem(
        symbol: 'BTC',
        name: 'Bitcoin',
        price: 67450.00,
        changePercent: 2.45,
        sparkline: [65000, 65200, 64800, 66100, 65900, 67100, 67450],
      ),
      TickerItem(
        symbol: 'ETH',
        name: 'Ethereum',
        price: 3520.50,
        changePercent: -0.82,
        sparkline: [3600, 3580, 3550, 3540, 3510, 3530, 3520.5],
      ),
      TickerItem(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        price: 228.40,
        changePercent: 1.15,
        sparkline: [224, 225, 226, 225.5, 227, 228, 228.4],
      ),
    ];
  }
}
