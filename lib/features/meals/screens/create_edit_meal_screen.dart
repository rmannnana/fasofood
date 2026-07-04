import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/meal_model.dart';
import '../../../widgets/asset_placeholder.dart';
import '../../cooks/provider/cooks_provider.dart';
import '../provider/meals_provider.dart';

class CreateEditMealScreen extends StatefulWidget {
  final String? mealId;

  const CreateEditMealScreen({super.key, this.mealId});

  @override
  State<CreateEditMealScreen> createState() => _CreateEditMealScreenState();
}

class _CreateEditMealScreenState extends State<CreateEditMealScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  String? _category;
  String? _city;
  bool _available = true;
  String _selectedImage = AppConstants.mealImages.first;
  MealModel? _editingMeal;

  bool get _isEditing => widget.mealId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      final meal = context
          .read<MealsProvider>()
          .allMeals
          .firstWhere((m) => m.id == widget.mealId);
      _editingMeal = meal;
      _titleController.text = meal.title;
      _descriptionController.text = meal.description;
      _priceController.text = meal.price.toStringAsFixed(0);
      _category = meal.category;
      _city = meal.city;
      _available = meal.available;
      _selectedImage = meal.imageUrl;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _pickImage() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Choisir une photo (galerie simulée)',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: AppConstants.mealImages.length,
              itemBuilder: (context, index) {
                final img = AppConstants.mealImages[index];
                return InkWell(
                  onTap: () {
                    setState(() => _selectedImage = img);
                    Navigator.pop(context);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: AssetPlaceholder(
                    assetPath: img,
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_category == null || _city == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    final mealsProvider = context.read<MealsProvider>();
    final cookProfile = context.read<CooksProvider>().myProfile!;

    if (_isEditing) {
      final updated = _editingMeal!.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _category,
        city: _city,
        price: double.tryParse(_priceController.text) ?? 0,
        imageUrl: _selectedImage,
        available: _available,
      );
      mealsProvider.updateMeal(updated);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Repas mis à jour')));
    } else {
      final newMeal = MealModel(
        id: mealsProvider.newId(),
        cookId: cookProfile.id,
        cookName: cookProfile.businessName,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _category!,
        city: _city!,
        price: double.tryParse(_priceController.text) ?? 0,
        imageUrl: _selectedImage,
        available: _available,
        rating: 0,
        reviewsCount: 0,
      );
      mealsProvider.addMeal(newMeal);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Repas créé')));
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: Text(_isEditing ? 'Modifier le repas' : 'Nouveau repas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: InkWell(
                  onTap: _pickImage,
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    children: [
                      AssetPlaceholder(
                        assetPath: _selectedImage,
                        width: double.infinity,
                        height: 160,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.primaryOrange,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titre'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Catégorie'),
                items: AppConstants.categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v),
                validator: (v) => v == null ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _city,
                decoration: const InputDecoration(labelText: 'Ville'),
                items: AppConstants.cities
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _city = v),
                validator: (v) => v == null ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Prix (FCFA)'),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Requis';
                  if (double.tryParse(v) == null) return 'Prix invalide';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Disponible'),
                value: _available,
                activeThumbColor: AppColors.primaryOrange,
                onChanged: (v) => setState(() => _available = v),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                child: Text(_isEditing ? 'Enregistrer' : 'Créer le repas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}