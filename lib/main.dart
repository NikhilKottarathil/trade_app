import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/watchlist/data/repositories/watchlist_repository_impl.dart';
import 'features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'features/watchlist/presentation/bloc/watchlist_event.dart';
import 'features/watchlist/presentation/pages/watchlist_page.dart';

void main() {
  runApp(const TradeApp());
}

class TradeApp extends StatelessWidget {
  const TradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '021 Trade',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorSchemeSeed: const Color(0xFF1A1A2E),
      ),
      home: BlocProvider(
        create: (_) => WatchlistBloc(
          repository: WatchlistRepositoryImpl(),
        )..add(const WatchlistStarted()),
        child: const WatchlistPage(),
      ),
    );
  }
}
