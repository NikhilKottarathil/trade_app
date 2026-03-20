import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_chip_button.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';

class WatchlistActionBar extends StatelessWidget {
  const WatchlistActionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        final isReorderMode = state is WatchlistLoaded && state.isReorderMode;

        return Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 0,
            bottom: 6,
          ),
          child: Row(
            children: [
              AppChipButton(icon: Icons.tune, label: 'Sort by', onTap: () {}),
              const SizedBox(width: 10),
              AppChipButton(
                icon: isReorderMode
                    ? Icons.check_rounded
                    : Icons.swap_vert_rounded,
                label: isReorderMode ? 'Done' : 'Reorder',
                isActive: isReorderMode,
                onTap: () {
                  context.read<WatchlistBloc>().add(
                    const WatchlistReorderModeToggled(),
                  );
                },
              ),
              const Spacer(),
              if (state is WatchlistLoaded)
                Text(
                  '${state.displayStocks.length} stocks',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
            ],
          ),
        );
      },
    );
  }
}
