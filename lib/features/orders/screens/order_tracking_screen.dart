import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/user_model.dart';
import '../../auth/provider/auth_provider.dart';
import '../provider/orders_provider.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;

  const OrderTrackingScreen({super.key, required this.orderId});

  static const _steps = [
    OrderStatus.pending,
    OrderStatus.accepted,
    OrderStatus.preparing,
    OrderStatus.onTheWay,
    OrderStatus.delivered,
  ];

  static const _icons = {
    OrderStatus.pending: Icons.hourglass_empty_rounded,
    OrderStatus.accepted: Icons.check_circle_outline_rounded,
    OrderStatus.preparing: Icons.soup_kitchen_rounded,
    OrderStatus.onTheWay: Icons.delivery_dining_rounded,
    OrderStatus.delivered: Icons.home_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final ordersProvider = context.watch<OrdersProvider>();
    final order = ordersProvider.orders.firstWhere((o) => o.id == orderId);
    final auth = context.watch<AuthProvider>();
    final isCook = auth.currentUser?.role == UserRole.cuisinier;
    final currentIndex = _steps.indexOf(
      order.status == OrderStatus.cancelled ? OrderStatus.pending : order.status,
    );

    return Scaffold(
      appBar: AppBar(title: Text('Commande ${order.orderNumber}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (order.status == OrderStatus.cancelled)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.cancel_rounded, color: AppColors.error),
                    SizedBox(width: 10),
                    Text('Cette commande a été annulée.',
                        style: TextStyle(
                            color: AppColors.error,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: List.generate(_steps.length, (index) {
                    final step = _steps[index];
                    final isDone = index <= currentIndex;
                    final isCurrent = index == currentIndex;
                    final isLast = index == _steps.length - 1;

                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 400),
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: isDone
                                      ? AppColors.primaryOrange
                                      : AppColors.lightGrey,
                                  shape: BoxShape.circle,
                                  boxShadow: isCurrent
                                      ? [
                                    BoxShadow(
                                      color: AppColors.primaryOrange
                                          .withValues(alpha: 0.35),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                      : [],
                                ),
                                child: Icon(
                                  _icons[step],
                                  color: isDone
                                      ? Colors.white
                                      : Colors.grey.shade400,
                                  size: 20,
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 400),
                                    width: 3,
                                    margin:
                                    const EdgeInsets.symmetric(vertical: 4),
                                    color: index < currentIndex
                                        ? AppColors.primaryOrange
                                        : Colors.grey.shade200,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 28, top: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step.label,
                                    style: TextStyle(
                                      fontWeight: isCurrent
                                          ? FontWeight.bold
                                          : FontWeight.w500,
                                      fontSize: 15,
                                      color: isDone
                                          ? AppColors.darkText
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                                  if (isCurrent)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 12,
                                            height: 12,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: AppColors.primaryOrange,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'En cours...',
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              color: Colors.grey.shade500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Adresse de livraison',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(order.deliveryAddress,
                      style: TextStyle(color: Colors.grey.shade600)),
                  const Divider(height: 24),
                  ...order.items.map(
                        (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${item.quantity}x ${item.meal.title}'),
                          Text('${item.subtotal.toStringAsFixed(0)} FCFA'),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        '${order.total.toStringAsFixed(0)} FCFA',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (isCook && order.status != OrderStatus.delivered)
              _CookActions(order: order),
            if (!isCook &&
                order.status == OrderStatus.delivered &&
                !order.reviewed)
              ElevatedButton.icon(
                onPressed: () => context.push('/orders/${order.id}/review'),
                icon: const Icon(Icons.star_rounded),
                label: const Text('Laisser un avis'),
              ),
          ],
        ),
      ),
    );
  }
}

class _CookActions extends StatelessWidget {
  final OrderModel order;

  const _CookActions({required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => context
                .read<OrdersProvider>()
                .updateStatus(order.id, OrderStatus.cancelled),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
            ),
            child: const Text('Annuler'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: order.status.next == null
                ? null
                : () => context
                .read<OrdersProvider>()
                .updateStatus(order.id, order.status.next!),
            child: Text(order.status.next == null
                ? 'Terminé'
                : 'Passer à : ${order.status.next!.label}'),
          ),
        ),
      ],
    );
  }
}