import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/stock_entity.dart';
import '../../domain/repositories/watchlist_repository.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final WatchlistRepository _repository;

  final Map<int, List<StockEntity>> _tabStocksCache = {};

  WatchlistBloc({required WatchlistRepository repository})
    : _repository = repository,
      super(const WatchlistInitial()) {
    on<WatchlistStarted>(_onStarted);
    on<WatchlistTabChanged>(_onTabChanged);
    on<WatchlistStockReordered>(_onStockReordered);
    on<WatchlistSearched>(_onSearched);
    on<WatchlistReorderModeToggled>(_onReorderModeToggled);
  }

  Future<void> _onStarted(
    WatchlistStarted event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoading(selectedTabIndex: 0));
    try {
      final stocks = await _repository.getWatchlistStocks(0);
      _tabStocksCache[0] = stocks;
      emit(
        WatchlistLoaded(
          stocks: stocks,
          filteredStocks: stocks,
          selectedTabIndex: 0,
        ),
      );
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  Future<void> _onTabChanged(
    WatchlistTabChanged event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    final keepReorderMode =
        currentState is WatchlistLoaded && currentState.isReorderMode;

    if (currentState is WatchlistLoaded) {
      _tabStocksCache[currentState.selectedTabIndex] = currentState.stocks;
    }

    final cachedStocks = _tabStocksCache[event.tabIndex];
    if (cachedStocks != null) {
      emit(
        WatchlistLoaded(
          stocks: cachedStocks,
          filteredStocks: cachedStocks,
          selectedTabIndex: event.tabIndex,
          isReorderMode: keepReorderMode,
        ),
      );
      return;
    }

    emit(WatchlistLoading(selectedTabIndex: event.tabIndex));
    try {
      final stocks = await _repository.getWatchlistStocks(event.tabIndex);
      _tabStocksCache[event.tabIndex] = stocks;
      emit(
        WatchlistLoaded(
          stocks: stocks,
          filteredStocks: stocks,
          selectedTabIndex: event.tabIndex,
          isReorderMode: keepReorderMode,
        ),
      );
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  Future<void> _onStockReordered(
    WatchlistStockReordered event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoaded) return;

    try {
      final reordered = await _repository.reorderStocks(
        stocks: currentState.stocks,
        oldIndex: event.oldIndex,
        newIndex: event.newIndex,
      );
      _tabStocksCache[currentState.selectedTabIndex] = reordered;
      emit(
        currentState.copyWith(
          stocks: reordered,
          filteredStocks: _filterStocks(reordered, currentState.searchQuery),
        ),
      );
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  void _onSearched(WatchlistSearched event, Emitter<WatchlistState> emit) {
    final currentState = state;
    if (currentState is! WatchlistLoaded) return;

    final filtered = _filterStocks(currentState.stocks, event.query);
    emit(
      currentState.copyWith(searchQuery: event.query, filteredStocks: filtered),
    );
  }

  void _onReorderModeToggled(
    WatchlistReorderModeToggled event,
    Emitter<WatchlistState> emit,
  ) {
    final currentState = state;
    if (currentState is! WatchlistLoaded) return;

    emit(
      currentState.copyWith(
        isReorderMode: !currentState.isReorderMode,
        searchQuery: !currentState.isReorderMode
            ? ''
            : currentState.searchQuery,
        filteredStocks: currentState.stocks,
      ),
    );
  }

  List<StockEntity> _filterStocks(List<StockEntity> stocks, String query) {
    if (query.isEmpty) return stocks;
    final lowerQuery = query.toLowerCase();
    return stocks.where((stock) {
      return stock.symbol.toLowerCase().contains(lowerQuery) ||
          stock.exchange.toLowerCase().contains(lowerQuery) ||
          stock.segment.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
