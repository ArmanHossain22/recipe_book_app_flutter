import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/app_strings.dart';
import '../../domain/entities/recipe.dart';
import '../model/recipe_model.dart';

class ApiService {
  Future<List<Recipe>> getRecipesByCategory(String category) async {
    final response = await http.get(Uri.parse('${AppStrings.baseUrl}/complexSearch?apiKey=${AppStrings.apiKey}&cuisine=$category'));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List results = json['results'] as List;
      return results.map((json) => RecipeModel.fromJson(json)).toList();
    } else{
      throw Exception('Failed to load recipes');
    }
  }

  Future<List<Recipe>> searchRecipes(String query) async {
    final response = await http.get(Uri.parse('${AppStrings.baseUrl}/complexSearch?apiKey=${AppStrings.apiKey}&query=$query'));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List results = json['results'] as List;
      return results.map((json) => RecipeModel.fromJson(json)).toList();
    } else{
      throw Exception('Failed to search recipes');
    }
  }
}