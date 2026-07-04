import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/provider/auth_provider.dart';
import '../../orders/provider/orders_provider.dart';
import '../provider/reviews_provider.dart';

class AddReviewScreen extends StatefulWidget {
  final String orderId;

  const AddReviewScreen({super.key, required this.orderId});

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  int _rating = 5;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    final order = context
        .read<OrdersProvider>()
        .orders
        .firstWhere((o) => o.id == widget.orderId);
    final user = context.read<AuthProvider>().currentUser!;

    for (final item in order.items) {
      context.read<ReviewsProvider>().addReview(
        mealId: item.meal.id,
        orderId: order.id,
        userId: user.id,
        userName: user.fullName,
        rating: _rating,
        comment: _commentController.text.trim(),
      );
    }
    context.read<OrdersProvider>().markReviewed(order.id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Merci pour votre avis !')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final order = context
        .watch<OrdersProvider>()
        .orders
        .firstWhere((o) => o.id == widget.orderId);

    return Scaffold(
      appBar: AppBar(title: const Text('Laisser un avis')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comment était votre commande ${order.orderNumber} ?',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final starValue = index + 1;
                  return IconButton(
                    onPressed: () => setState(() => _rating = starValue),
                    icon: Icon(
                      starValue <= _rating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: Colors.amber,
                      size: 38,
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Votre commentaire',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            TextField(
              controller: _commentController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Partagez votre expérience...',
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Envoyer mon avis'),
            ),
          ],
        ),
      ),
    );
  }
}