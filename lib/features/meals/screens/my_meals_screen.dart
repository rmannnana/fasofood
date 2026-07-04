import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/asset_placeholder.dart';
import '../../auth/provider/auth_provider.dart';
import '../../cooks/provider/cooks_provider.dart';
import '../provider/meals_provider.dart';

class MyMealsScreen extends StatelessWidget {
  const MyMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cooksProvider = context.watch<CooksProvider>();
    final auth = context.watch<AuthProvider>();

    if (!cooksProvider.hasProfile) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mes repas')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.storefront_outlined,
                    size: 64, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                Text(
                  'Créez d\'abord votre profil cuisinier',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () =>
                      context.push('/profile/create-cook-profile'),
                  child: const Text('Créer mon profil'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final myProfile = cooksProvider.myProfile!;
    final meals = context.watch<MealsProvider>().mealsByCook(myProfile.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Mes repas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/my-meals/create'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ajouter'),
      ),
      body: meals.isEmpty
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant_menu_outlined,
                size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              'Vous n\'avez encore ajouté aucun repas',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
        itemCount: meals.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final meal = meals[index];
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                AssetPlaceholder(
                  assetPath: meal.imageUrl,
                  width: 64,
                  height: 64,
                  borderRadius: BorderRadius.circular(12),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(meal.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14.5)),
                      const SizedBox(height: 4),
                      Text('${meal.price.toStringAsFixed(0)} FCFA',
                          style: const TextStyle(
                              color: AppColors.primaryOrange,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: meal.available
                              ? AppColors.success.withValues(alpha: 0.12)
                              : AppColors.error.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          meal.available ? 'Disponible' : 'Indisponible',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: meal.available
                                ? AppColors.success
                                : AppColors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') {
                      context.push('/my-meals/edit/${meal.id}');
                    } else if (value == 'delete') {
                      _confirmDelete(context, meal.id);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                        value: 'edit', child: Text('Modifier')),
                    PopupMenuItem(
                        value: 'delete', child: Text('Supprimer')),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _confirmDelete(BuildContext context, String mealId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Supprimer ce repas ?'),
        content: const Text('Cette action est irréversible.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<MealsProvider>().deleteMeal(mealId);
              Navigator.pop(ctx);
            },
            child:
            const Text('Supprimer', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}