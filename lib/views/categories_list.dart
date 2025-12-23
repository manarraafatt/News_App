import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/views/category_card.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  final List<CategoryModel> categories = const [
    
    CategoryModel(image: "assets/health.avif", categoryName: "Health"),
    CategoryModel(image: "assets/sports.jpg", categoryName: "Sports"),
    CategoryModel(image: "assets/entertaiment.avif", categoryName: "Entertainment"),
    CategoryModel(image: "assets/technology.jpeg", categoryName: "Technology"),
    CategoryModel(image: "assets/science.avif", categoryName: "Science"),
    CategoryModel(image: "assets/business.avif", categoryName: "Business"),
    CategoryModel(image: "assets/general.jpg", categoryName: "General"),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context , index){
          return CategoryCard(
            category: categories[index],
          );
        }),
      );
  }
}