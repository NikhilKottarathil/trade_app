import '../../domain/entities/stock_entity.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/sample_stock_data.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  @override
  Future<List<StockEntity>> getWatchlistStocks(int watchlistId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List<StockEntity>.from(SampleStockData.getByIndex(watchlistId));
  }

  @override
  Future<List<StockEntity>> reorderStocks({
    required List<StockEntity> stocks,
    required int oldIndex,
    required int newIndex,
  }) async {
    final updatedList = List<StockEntity>.from(stocks);
    final item = updatedList.removeAt(oldIndex);
    updatedList.insert(newIndex, item);
    return updatedList;
  }
}
