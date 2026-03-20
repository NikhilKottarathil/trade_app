import '../../domain/entities/stock_entity.dart';

abstract final class SampleStockData {
  static List<StockEntity> getByIndex(int index) {
    return switch (index) {
      0 => _watchlist1,
      1 => _watchlist2,
      2 => _watchlist3,
      _ => _watchlist1,
    };
  }

  static const _watchlist1 = [
    StockEntity(
      symbol: 'RELIANCE',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 2945.50,
      changeAmount: 34.75,
      changePercent: 1.19,
    ),
    StockEntity(
      symbol: 'TCS',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 3876.20,
      changeAmount: -28.40,
      changePercent: -0.73,
    ),
    StockEntity(
      symbol: 'HDFCBANK',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1654.80,
      changeAmount: 12.30,
      changePercent: 0.75,
    ),
    StockEntity(
      symbol: 'INFY',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1542.60,
      changeAmount: 18.90,
      changePercent: 1.24,
    ),
    StockEntity(
      symbol: 'ICICIBANK',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1087.45,
      changeAmount: -5.60,
      changePercent: -0.51,
    ),
    StockEntity(
      symbol: 'SBIN',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 756.30,
      changeAmount: 8.45,
      changePercent: 1.13,
    ),
    StockEntity(
      symbol: 'BHARTIARTL',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1234.50,
      changeAmount: 0.00,
      changePercent: 0.00,
    ),
  ];

  static const _watchlist2 = [
    StockEntity(
      symbol: 'TATAMOTORS',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 987.60,
      changeAmount: 15.20,
      changePercent: 1.56,
    ),
    StockEntity(
      symbol: 'WIPRO',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 465.30,
      changeAmount: -3.80,
      changePercent: -0.81,
    ),
    StockEntity(
      symbol: 'MARUTI',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 12450.75,
      changeAmount: 185.40,
      changePercent: 1.51,
    ),
    StockEntity(
      symbol: 'SUNPHARMA',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1678.90,
      changeAmount: -22.10,
      changePercent: -1.30,
    ),
    StockEntity(
      symbol: 'AXISBANK',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 1123.40,
      changeAmount: 9.85,
      changePercent: 0.88,
    ),
  ];

  static const _watchlist3 = [
    StockEntity(
      symbol: 'ADANIENT',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 3245.80,
      changeAmount: -45.60,
      changePercent: -1.39,
    ),
    StockEntity(
      symbol: 'LT',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 3564.20,
      changeAmount: 42.70,
      changePercent: 1.21,
    ),
    StockEntity(
      symbol: 'BAJFINANCE',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 6987.50,
      changeAmount: 78.30,
      changePercent: 1.13,
    ),
    StockEntity(
      symbol: 'TITAN',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 3456.90,
      changeAmount: -18.40,
      changePercent: -0.53,
    ),
    StockEntity(
      symbol: 'ASIANPAINT',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 2876.40,
      changeAmount: 0.00,
      changePercent: 0.00,
    ),
    StockEntity(
      symbol: 'NESTLEIND',
      exchange: 'NSE',
      segment: 'EQ',
      currentPrice: 24567.80,
      changeAmount: 312.50,
      changePercent: 1.29,
    ),
  ];
}
