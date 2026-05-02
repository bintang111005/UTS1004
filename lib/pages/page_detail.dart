import 'package:flutter/material.dart';
import 'package:uts_1004/model/model.dart';

class PageDetail extends StatelessWidget {
  final Meal meal;
  const PageDetail({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal.strMeal ?? 'Detail')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.strMealThumb!, width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.strMeal!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("Asal: ${meal.strArea}"),
                  const Divider(height: 30),
                  const Text("Bahan-bahan:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  meal.ingredients.isEmpty
                      ? const Text("- Tidak ada data bahan -")
                      : Column(children: meal.ingredients.map((e) => Text("• $e")).toList()),
                  const SizedBox(height: 20),
                  const Text("Instruksi Memasak:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(meal.strInstructions!),
                  const SizedBox(height: 30),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}