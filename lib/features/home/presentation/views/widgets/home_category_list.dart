import 'package:flutter/material.dart';
import 'package:hesba/features/transactions/data/models/category_model.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_category_item.dart';

class HomeCategoryList extends StatelessWidget {
  const HomeCategoryList({super.key, required this.categories});
  final List<CategoryModel> categories;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,

        itemBuilder: (context, index) {
          return HomeCategoryItem(categoryModel: categories[index]);
        },
      ),
    );
  }
}
