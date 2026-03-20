import 'package:equatable/equatable.dart';

import '../../domain/entities/stock_entity.dart';

sealed class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

final class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

final class WatchlistLoading extends WatchlistState {
  final int selectedTabIndex;

  const WatchlistLoading({this.selectedTabIndex = 0});

  @override
  List<Object?> get props => [selectedTabIndex];
}

final class WatchlistLoaded extends WatchlistState {
  final List<StockEntity> stocks;
  final List<StockEntity> filteredStocks;
  final String searchQuery;
  final bool isReorderMode;
  final int selectedTabIndex;

  const WatchlistLoaded({
    required this.stocks,
    required this.filteredStocks,
    this.searchQuery = '',
    this.isReorderMode = false,
    this.selectedTabIndex = 0,
  });

  List<StockEntity> get displayStocks =>
      searchQuery.isEmpty ? stocks : filteredStocks;

  WatchlistLoaded copyWith({
    List<StockEntity>? stocks,
    List<StockEntity>? filteredStocks,
    String? searchQuery,
    bool? isReorderMode,
    int? selectedTabIndex,
  }) {
    return WatchlistLoaded(
      stocks: stocks ?? this.stocks,
      filteredStocks: filteredStocks ?? this.filteredStocks,
      searchQuery: searchQuery ?? this.searchQuery,
      isReorderMode: isReorderMode ?? this.isReorderMode,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [
    stocks,
    filteredStocks,
    searchQuery,
    isReorderMode,
    selectedTabIndex,
  ];
}

final class WatchlistError extends WatchlistState {
  final String message;

  const WatchlistError({required this.message});

  @override
  List<Object?> get props => [message];
}
