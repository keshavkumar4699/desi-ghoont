import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../theme.dart';

class InventoryTab extends StatelessWidget {
  const InventoryTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, state, _) {
        final criticalItems = state.inventory.where((item) => item.isCritical).toList();

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (criticalItems.isNotEmpty) ...[
                      // Critical warning cards
                      ...criticalItems.map((item) => Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.errorContainer,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'STOCK KHATAM',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.onErrorContainer,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.name,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: AppColors.onErrorContainer,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              height: 8,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: 0.05,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.error,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Sirf ${item.quantity.toInt()} ${item.unit} Baaki',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.error,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      )).toList(),
                      const SizedBox(height: 8),
                    ],
                    Text(
                      'Stock ki Detail',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: AppColors.onSurface,
                          ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = state.inventory[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: item.baseColor.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              _getIcon(item.icon),
                              color: item.isCritical ? AppColors.error : AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Text(
                                  '${item.quantity.toInt()} ${item.unit} available ${item.isCritical ? "(Critical)" : ""}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: item.isCritical ? AppColors.error : AppColors.outline,
                                        fontWeight: item.isCritical ? FontWeight.bold : FontWeight.normal,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              state.addInventory(item.id, 5); // Add 5 units
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: AppColors.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add,
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: state.inventory.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        );
      },
    );
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'water_drop':
        return Icons.water_drop;
      case 'nutrition':
        return Icons.eco;
      case 'icecream':
        return Icons.icecream;
      case 'restaurant':
        return Icons.restaurant;
      case 'bakery_dining':
        return Icons.bakery_dining;
      case 'eco':
        return Icons.eco;
      default:
        return Icons.inventory;
    }
  }
}
