import 'package:equatable/equatable.dart';

sealed class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

final class WatchlistStarted extends WatchlistEvent {
  const WatchlistStarted();
}

final class WatchlistStockReordered extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const WatchlistStockReordered({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

final class WatchlistSearched extends WatchlistEvent {
  final String query;

  const WatchlistSearched({required this.query});

  @override
  List<Object?> get props => [query];
}

final class WatchlistReorderModeToggled extends WatchlistEvent {
  const WatchlistReorderModeToggled();
}

final class WatchlistTabChanged extends WatchlistEvent {
  final int tabIndex;

  const WatchlistTabChanged({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}
