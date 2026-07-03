import 'cart_item_model.dart';

enum OrderStatus { pending, accepted, preparing, onTheWay, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.accepted:
        return 'Acceptée';
      case OrderStatus.preparing:
        return 'En préparation';
      case OrderStatus.onTheWay:
        return 'En livraison';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
    }
  }

  OrderStatus? get next {
    switch (this) {
      case OrderStatus.pending:
        return OrderStatus.accepted;
      case OrderStatus.accepted:
        return OrderStatus.preparing;
      case OrderStatus.preparing:
        return OrderStatus.onTheWay;
      case OrderStatus.onTheWay:
        return OrderStatus.delivered;
      case OrderStatus.delivered:
      case OrderStatus.cancelled:
        return null;
    }
  }
}

class OrderModel {
  final String id;
  final String orderNumber;
  final DateTime date;
  final List<CartItemModel> items;
  final double total;
  OrderStatus status;
  final String clientId;
  final String clientName;
  final String cookId;
  final String deliveryAddress;
  bool reviewed;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.items,
    required this.total,
    required this.clientId,
    required this.clientName,
    required this.cookId,
    required this.deliveryAddress,
    this.status = OrderStatus.pending,
    this.reviewed = false,
  });
}