import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/datasources/sample_market_index_data.dart';
import '../../domain/entities/market_index_entity.dart';

final _priceFormatter = NumberFormat('#,##0.00');

class MarketIndicesBar extends StatelessWidget {
  const MarketIndicesBar({super.key});

  @override
  Widget build(BuildContext context) {
    const indices = SampleMarketIndexData.indices;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.scaffoldBackground,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: SizedBox(
        height: 72,
        child: Row(
          children: [
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: indices.length,
                separatorBuilder: (_, _) => const VerticalDivider(
                  width: 1,
                  thickness: 0.5,
                  color: AppColors.divider,
                  indent: 16,
                  endIndent: 16,
                ),
                itemBuilder: (context, index) {
                  return _IndexCard(index: indices[index]);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.only(right: 8, left: 4),
              child: const Icon(
                Icons.chevron_right,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IndexCard extends StatelessWidget {
  final MarketIndexEntity index;

  const _IndexCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final changeColor =
        index.isPositive ? AppColors.gainGreen : AppColors.lossRed;
    final sign = index.changeAmount >= 0 ? '' : '-';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Text(
                index.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                index.exchange,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                _priceFormatter.format(index.currentValue),
                style: theme.textTheme.labelMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$sign${index.changeAmount.abs().toStringAsFixed(2)} (${index.changePercent.abs().toStringAsFixed(2)}%)',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontSize: 12,
                  color: changeColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
