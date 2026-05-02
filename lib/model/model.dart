import 'dart:convert';

MealResponse mealResponseFromJson(String str) => MealResponse.fromJson(json.decode(str));

class MealResponse {
  List<Meal>? meals;
  MealResponse({this.meals});

  factory MealResponse.fromJson(Map<String, dynamic> json) => MealResponse(
    meals: json["meals"] == null
        ? []
        : List<Meal>.from(json["meals"]!.map((x) => Meal.fromJson(x))),
  );
}

class Meal {
  String? strMeal;
  String? strMealThumb;
  String? idMeal;
  String? strArea;
  String? strCountry;
  String? strInstructions;
  List<String> ingredients = [];

  Meal({
    this.strMeal,
    this.strMealThumb,
    this.idMeal,
    this.strArea,
    this.strCountry,
    this.strInstructions,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> tempIngredients = [];
    for (int i = 1; i <= 20; i++) {
      String? ing = json['strIngredient$i'];
      String? mea = json['strMeasure$i'];
      if (ing != null && ing.isNotEmpty) {
        tempIngredients.add("${mea ?? ''} $ing".trim());
      }
    }

    return Meal(
      strMeal: json["strMeal"],
      strMealThumb: json["strMealThumb"],
      idMeal: json["idMeal"],
      strArea: json["strArea"],
      strCountry: json["strCountry"],
      strInstructions: json["strInstructions"] ?? "Instruksi tidak tersedia di data.json",
      ingredients: tempIngredients,
    );
  }
}