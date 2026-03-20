import '../../domain/entities/market_index_entity.dart';

abstract final class SampleMarketIndexData {
  static const List<MarketIndexEntity> indices = [
    MarketIndexEntity(
      name: 'NIFTY 50',
      exchange: 'NSE',
      currentValue: 22456.80,
      changeAmount: 128.45,
      changePercent: 0.57,
    ),
    MarketIndexEntity(
      name: 'SENSEX',
      exchange: 'BSE',
      currentValue: 73876.50,
      changeAmount: 410.25,
      changePercent: 0.56,
    ),
    MarketIndexEntity(
      name: 'BANK NIFTY',
      exchange: 'NSE',
      currentValue: 47325.60,
      changeAmount: -156.30,
      changePercent: -0.33,
    ),
    MarketIndexEntity(
      name: 'NIFTY IT',
      exchange: 'NSE',
      currentValue: 34892.15,
      changeAmount: 245.80,
      changePercent: 0.71,
    ),
  ];
}
