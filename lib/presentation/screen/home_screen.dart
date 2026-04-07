import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe_book_app/presentation/provider/recipe_provider.dart';
import 'package:recipe_book_app/presentation/screen/search_screen.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../widget/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
    "Italian",
    "Chinese",
    "Mexican",
    "Indian",
    "French",
    "Thai"
  ];

  String _selectedCategory = "Italian";
  final RecipeProvider _recipeProvider = RecipeProvider();

  @override
  void initState() {
    super.initState();
    fetchRecipeByCategory();
  }

  Future<void> fetchRecipeByCategory() async {
    await _recipeProvider.fetchRecipesByCategory(_selectedCategory);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(16),
          child: ClipRRect(
            borderRadius: .circular(100),
            child: Image.network(
              AppStrings.profileImageUrl,
              width: 40,
              height: 40,
            ),
          ),
        ),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              AppStrings.welcomeBack,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16
              ),
            ),
            Text(
              "Arman Hossain",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: .w600
              ),
            )
          ],
        ),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen()));
            },
            icon: Icon(Icons.search)
          ),
          SizedBox(width: 20),
          Icon(Icons.notifications),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              AppStrings.categories,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 24,
                fontWeight: .w600
              ),
            ),
            _buildCategoryList(),
            Expanded(
              child: Consumer<RecipeProvider>(
                builder: (context, recipeProvider, child){
                  if(_recipeProvider.isLoading){
                    return Center(child: CircularProgressIndicator());
                  }

                  if(_recipeProvider.categoryRecipes.isEmpty){
                    return Center(
                      child: Text(
                        AppStrings.noRecipesFound,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: .w600
                        ),
                      )
                    );
                  }

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _recipeProvider.categoryRecipes.length,
                    itemBuilder: (context, index){
                      return RecipeCard(
                        recipe: _recipeProvider.categoryRecipes[index],
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryList(){
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: .horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index){
          final category = categories[index];
          final isSelected = category == _selectedCategory;

          return Padding(
            padding: const EdgeInsets.all(4.0),
            child: GestureDetector(
              onTap: (){
                if(_selectedCategory == category) return;
                setState(() {
                  _selectedCategory = category;
                  context.read<RecipeProvider>().fetchRecipesByCategory(_selectedCategory);
                });
              },
              child: Container(
                padding: .symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: .circular(20),
                  border: .all(
                    color: isSelected ? AppColors.primary : AppColors.grey200,
                    width: 1
                  )
                ),
                child: Center(
                  child: Text(
                    category,
                    style: TextStyle(
                      color: isSelected ? AppColors.white70 : AppColors.primary,
                      fontSize: 16,
                      fontWeight: .w600
                    )
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
