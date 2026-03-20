import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';

class WatchlistTabs extends StatefulWidget {
  const WatchlistTabs({super.key});

  @override
  State<WatchlistTabs> createState() => _WatchlistTabsState();
}

class _WatchlistTabsState extends State<WatchlistTabs>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return;
    context.read<WatchlistBloc>().add(
      WatchlistTabChanged(tabIndex: _tabController.index),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WatchlistBloc, WatchlistState>(
      listenWhen: (prev, curr) {
        final prevTab = prev is WatchlistLoaded
            ? prev.selectedTabIndex
            : (prev is WatchlistLoading ? prev.selectedTabIndex : -1);
        final currTab = curr is WatchlistLoaded
            ? curr.selectedTabIndex
            : (curr is WatchlistLoading ? curr.selectedTabIndex : -1);
        return prevTab != currTab;
      },
      listener: (context, state) {
        final tabIndex = state is WatchlistLoaded
            ? state.selectedTabIndex
            : (state is WatchlistLoading ? state.selectedTabIndex : 0);
        if (_tabController.index != tabIndex) {
          _tabController.animateTo(tabIndex);
        }
      },
      child: Container(
        color: AppColors.surfaceSecondary,
        child: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabAlignment: TabAlignment.fill,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          labelPadding: const EdgeInsets.symmetric(horizontal: 6),
          dividerHeight: 0,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.primary,
          ),
          labelColor: Colors.white,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          indicatorPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 4,
          ),
          tabs: const [
            Tab(text: 'Watchlist 1'),
            Tab(text: 'Watchlist 2'),
            Tab(text: 'Watchlist 3'),
          ],
        ),
      ),
    );
  }
}
