import 'package:flutter/material.dart';
import 'package:news_app/models/news_list_view_builder.dart';
import 'package:news_app/views/categories_list.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("News"),
            Text("Cloud", style: TextStyle(color: Colors.orange)),
          ],
        ),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoriesList()),

            SliverToBoxAdapter(child: SizedBox(height: 10)),

            NewsListViewBuilder(
              category: 'general',
            )
          ],
        ),
      ),
    );
  }
}

