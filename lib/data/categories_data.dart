import 'package:flutter/material.dart';
import '../models/product.dart';

class CategoryItem {
  final String label;
  final IconData icon;
  final ProductCategory? category; // null == "All"

  const CategoryItem({required this.label, required this.icon, this.category});
}

const List<CategoryItem> homeCategories = [
  CategoryItem(
    label: 'Eyeglasses',
    icon: Icons.remove_red_eye_outlined,
    category: ProductCategory.eyeglasses,
  ),
  CategoryItem(
    label: 'Sunglasses',
    icon: Icons.wb_sunny_outlined,
    category: ProductCategory.sunglasses,
  ),
  CategoryItem(
    label: 'Contacts',
    icon: Icons.circle_outlined,
    category: ProductCategory.contacts,
  ),
];

const List<CategoryItem> shopTabs = [
  CategoryItem(label: 'All', icon: Icons.apps),
  CategoryItem(
    label: 'Eyeglasses',
    icon: Icons.remove_red_eye_outlined,
    category: ProductCategory.eyeglasses,
  ),
  CategoryItem(
    label: 'Sunglasses',
    icon: Icons.wb_sunny_outlined,
    category: ProductCategory.sunglasses,
  ),
  CategoryItem(
    label: 'Contacts',
    icon: Icons.circle_outlined,
    category: ProductCategory.contacts,
  ),
];
