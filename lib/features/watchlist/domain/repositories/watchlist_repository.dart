import '../entities/stock_entity.dart';

abstract class WatchlistRepository {
  Future<List<StockEntity>> getWatchlistStocks(int watchlistId);

  Future<List<StockEntity>> reorderStocks({
    required List<StockEntity> stocks,
    required int oldIndex,
    required int newIndex,
  });
}
