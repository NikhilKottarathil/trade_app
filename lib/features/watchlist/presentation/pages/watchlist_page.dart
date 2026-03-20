import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_state.dart';
import '../../../../core/widgets/shimmer_list_tile.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../widgets/market_indices_bar.dart';
import '../widgets/stock_tile.dart';
import '../widgets/watchlist_action_bar.dart';
import '../widgets/watchlist_search.dart';
import '../widgets/watchlist_tabs.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const MarketIndicesBar(),
            const WatchlistTabs(),
            const WatchlistSearch(),
            const WatchlistActionBar(),
            Expanded(
              child: BlocBuilder<WatchlistBloc, WatchlistState>(
                builder: (context, state) {
                  return switch (state) {
                    WatchlistInitial() => const SizedBox.shrink(),
                    WatchlistLoading() => _buildLoadingState(),
                    WatchlistLoaded() => _buildLoadedState(context, state),
                    WatchlistError(:final message) => AppErrorState(
                      message: message,
                      onRetry: () => context.read<WatchlistBloc>().add(
                        const WatchlistStarted(),
                      ),
                    ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      itemCount: 6,
      itemBuilder: (context, index) =>
          ShimmerListTile(key: ValueKey('shimmer_$index')),
    );
  }

  Widget _buildLoadedState(BuildContext context, WatchlistLoaded state) {
    final stocks = state.displayStocks;

    if (stocks.isEmpty) {
      return const AppEmptyState(
        icon: Icons.search_off_rounded,
        title: 'No instruments found',
        subtitle: 'Try a different search term',
      );
    }

    if (state.isReorderMode) {
      return ReorderableListView.builder(
        itemCount: stocks.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        proxyDecorator: _proxyDecorator,
        onReorder: (oldIndex, newIndex) {
          if (newIndex > oldIndex) newIndex--;
          context.read<WatchlistBloc>().add(
            WatchlistStockReordered(oldIndex: oldIndex, newIndex: newIndex),
          );
        },
        itemBuilder: (context, index) {
          final stock = stocks[index];
          return StockTile(
            key: ValueKey('${stock.symbol}_${stock.exchange}'),
            stock: stock,
            index: index,
            showDragHandle: true,
          );
        },
      );
    }

    return ListView.separated(
      itemCount: stocks.length,
      separatorBuilder: (context, index) => const Divider(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final stock = stocks[index];
        return StockTile(
          key: ValueKey('${stock.symbol}_${stock.exchange}'),
          stock: stock,
          index: index,
        );
      },
    );
  }

  Widget _proxyDecorator(Widget child, int index, Animation<double> animation) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final elevateAnim = Tween<double>(
          begin: 0,
          end: 6,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));
        return Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: elevateAnim.value * 2,
                  spreadRadius: elevateAnim.value / 4,
                  offset: Offset(0, elevateAnim.value / 2),
                ),
              ],
            ),
            child: child,
          ),
        );
      },
    );
  }
}
