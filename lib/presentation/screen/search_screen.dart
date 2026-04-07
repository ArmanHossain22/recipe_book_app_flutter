import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe_book_app/presentation/provider/recipe_provider.dart';
import 'package:recipe_book_app/presentation/widget/recipe_card.dart';

import '../../core/app_strings.dart';
import '../widget/search_recipe_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchTEController = TextEditingController();
  final RecipeProvider _recipeProvider = RecipeProvider();

  @override
  void dispose() {
    super.dispose();
    _searchTEController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchTEController,
          decoration: InputDecoration(
            hintText: AppStrings.searchHint,
            border: InputBorder.none
          ),
          onSubmitted: (value){
            if(value.isNotEmpty){
              context.read<RecipeProvider>().searchRecipes(value);
            }
          },
        ),
        actions: [
          IconButton(
            onPressed: (){
              _searchTEController.clear();
              context.read<RecipeProvider>().clearSearchResults();
            },
            icon: Icon(Icons.clear_all)
          ),
        ],
      ),
      body: Consumer<RecipeProvider>(
        builder: (context, recipeProvider, child){
          if(_recipeProvider.isLoading){
            return Center(child: CircularProgressIndicator());
          }

          if(_recipeProvider.searchResults.isEmpty){
            return Center(
              child: Text(
                AppStrings.noRecipesFound,
              ),
            );
          }

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75
            ),
            itemBuilder: (context, index){
              return SearchRecipeCard(recipe: _recipeProvider.searchResults[index]);
            }
          );
        }
      ),
    );
  }
}
