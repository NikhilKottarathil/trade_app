import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_search_bar.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';

class WatchlistSearch extends StatefulWidget {
  const WatchlistSearch({super.key});

  @override
  State<WatchlistSearch> createState() => _WatchlistSearchState();
}

class _WatchlistSearchState extends State<WatchlistSearch> {
  final _searchKey = GlobalKey<AppSearchBarState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<WatchlistBloc, WatchlistState>(
      listenWhen: (prev, curr) {
        if (curr is! WatchlistLoaded) return false;
        final prevReorder =
            prev is WatchlistLoaded ? prev.isReorderMode : false;
        final prevTab = prev is WatchlistLoaded ? prev.selectedTabIndex : -1;
        return (!prevReorder && curr.isReorderMode) ||
            prevTab != curr.selectedTabIndex;
      },
      listener: (_, _) {
        _searchKey.currentState?.controller.clear();
      },
      child: AppSearchBar(
        key: _searchKey,
        hintText: 'Search for instruments',
        onChanged: (query) {
          context.read<WatchlistBloc>().add(WatchlistSearched(query: query));
        },
      ),
    );
  }
}
