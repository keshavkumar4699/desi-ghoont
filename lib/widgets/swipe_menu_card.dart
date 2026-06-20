import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme.dart';

class SwipeMenuCard extends StatelessWidget {
  final MenuItem item;
  final Function(MenuItem, bool) onSale;

  const SwipeMenuCard({
    Key? key,
    required this.item,
    required this.onSale,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.horizontal,
      movementDuration: const Duration(milliseconds: 300),
      resizeDuration: null, // Don't resize since we want it to bounce back
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.endToStart) {
          // Swiped left -> Offline Sale
          onSale(item, false);
        } else if (direction == DismissDirection.startToEnd) {
          // Swiped right -> Online Sale
          onSale(item, true);
        }
        // Always return false to bounce the card back (it's just a gesture trigger)
        return false;
      },
      background: Container(
        decoration: BoxDecoration(
          color: AppColors.secondaryContainer, // Online Blue
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.wifi, color: AppColors.secondary, size: 32),
      ),
      secondaryBackground: Container(
        decoration: BoxDecoration(
          color: AppColors.errorContainer, // Offline Red/Orange
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.money_off, color: AppColors.error, size: 32),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: item.cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.name,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.onSurface,
                  ),
            ),
            Text(
              '₹${item.price.toInt()}',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
