import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/stock_entity.dart';

final _priceFormatter = NumberFormat('#,##0.00');

class StockTile extends StatelessWidget {
  final StockEntity stock;
  final int index;
  final bool showDragHandle;

  const StockTile({
    required this.stock,
    required this.index,
    this.showDragHandle = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final priceColor = stock.isFlat
        ? AppColors.textPrimary
        : (stock.isPositive ? AppColors.gainGreen : AppColors.lossRed);
    final changeColor = stock.isFlat
        ? AppColors.textSecondary
        : (stock.isPositive ? AppColors.gainGreen : AppColors.lossRed);

    return Container(
      color: AppColors.scaffoldBackground,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (showDragHandle) ...[
            ReorderableDragStartListener(
              index: index,
              child: const Icon(
                Icons.drag_indicator_rounded,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stock.symbol,
                  style: theme.textTheme.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  stock.exchangeSegmentLabel,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _priceFormatter.format(stock.currentPrice),
                style: theme.textTheme.titleSmall?.copyWith(color: priceColor),
              ),
              const SizedBox(height: 2),
              Text(
                stock.formattedChange,
                style: theme.textTheme.bodySmall?.copyWith(color: changeColor),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
