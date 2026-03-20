import 'package:equatable/equatable.dart';

class MarketIndexEntity extends Equatable {
  final String name;
  final String exchange;
  final double currentValue;
  final double changeAmount;
  final double changePercent;

  const MarketIndexEntity({
    required this.name,
    required this.exchange,
    required this.currentValue,
    required this.changeAmount,
    required this.changePercent,
  });

  bool get isPositive => changeAmount >= 0;

  @override
  List<Object?> get props => [
    name,
    exchange,
    currentValue,
    changeAmount,
    changePercent,
  ];
}
