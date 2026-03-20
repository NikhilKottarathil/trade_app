import 'package:equatable/equatable.dart';

class StockEntity extends Equatable {
  final String symbol;
  final String exchange;
  final String segment;
  final double currentPrice;
  final double changeAmount;
  final double changePercent;

  const StockEntity({
    required this.symbol,
    required this.exchange,
    required this.segment,
    required this.currentPrice,
    required this.changeAmount,
    required this.changePercent,
  });

  bool get isPositive => changeAmount >= 0;

  bool get isFlat => changeAmount == 0 && changePercent == 0;

  String get exchangeSegmentLabel =>
      segment.isEmpty ? exchange : '$exchange | $segment';

  String get formattedChange {
    if (isFlat) return '0.00 (0.00%)';
    final sign = isPositive ? '' : '-';
    return '$sign${changeAmount.abs().toStringAsFixed(2)} (${changePercent.abs().toStringAsFixed(2)}%)';
  }

  StockEntity copyWith({
    String? symbol,
    String? exchange,
    String? segment,
    double? currentPrice,
    double? changeAmount,
    double? changePercent,
  }) {
    return StockEntity(
      symbol: symbol ?? this.symbol,
      exchange: exchange ?? this.exchange,
      segment: segment ?? this.segment,
      currentPrice: currentPrice ?? this.currentPrice,
      changeAmount: changeAmount ?? this.changeAmount,
      changePercent: changePercent ?? this.changePercent,
    );
  }

  @override
  List<Object?> get props => [
    symbol,
    exchange,
    segment,
    currentPrice,
    changeAmount,
    changePercent,
  ];
}
