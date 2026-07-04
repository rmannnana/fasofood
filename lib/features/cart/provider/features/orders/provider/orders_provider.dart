import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../../../../../data/models/cart_item_model.dart';
import '../../../../../../data/models/order_model.dart';

class OrdersProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];
  final Map<String, Timer> _timers = {};

  List<OrderModel> get orders => List.unmodifiable(_orders.reversed);

  List<OrderModel> ordersForCook(String cookId) =>
      _orders.where((o) => o.cookId == cookId).toList().reversed.toList();

  OrderModel createOrder({
    required List<CartItemModel> items,
    required double total,
    required String clientId,
    required String clientName,
    required String deliveryAddress,
  }) {
    final cookId = items.first.meal.cookId;
    final order = OrderModel(
      id: const Uuid().v4(),
      orderNumber: '#FF${1000 + _orders.length + 1}',
      date: DateTime.now(),
      items: List.from(items),
      total: total,
      clientId: clientId,
      clientName: clientName,
      cookId: cookId,
      deliveryAddress: deliveryAddress,
    );
    _orders.add(order);
    _startAutoProgress(order);
    notifyListeners();
    return order;
  }

  void _startAutoProgress(OrderModel order) {
    _timers[order.id]?.cancel();
    _timers[order.id] = Timer.periodic(const Duration(seconds: 3), (timer) {
      final next = order.status.next;
      if (next == null || order.status == OrderStatus.cancelled) {
        timer.cancel();
        _timers.remove(order.id);
        return;
      }
      order.status = next;
      notifyListeners();
      if (next == OrderStatus.delivered) {
        timer.cancel();
        _timers.remove(order.id);
      }
    });
  }

  void updateStatus(String orderId, OrderStatus status) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.status = status;
    if (status == OrderStatus.delivered || status == OrderStatus.cancelled) {
      _timers[orderId]?.cancel();
      _timers.remove(orderId);
    }
    notifyListeners();
  }

  void markReviewed(String orderId) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.reviewed = true;
    notifyListeners();
  }

  @override
  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    super.dispose();
  }
}