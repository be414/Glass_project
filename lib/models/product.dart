import 'package:flutter/material.dart';

enum ProductCategory { eyeglasses, sunglasses, contacts }

extension ProductCategoryX on ProductCategory {
  String get label {
    switch (this) {
      case ProductCategory.eyeglasses:
        return 'Eyeglasses';
      case ProductCategory.sunglasses:
        return 'Sunglasses';
      case ProductCategory.contacts:
        return 'Contacts';
    }
  }
}

class Product {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final ProductCategory category;
  final Color frameColor;
  final bool isSunglasses;
  final double rating;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.category,
    required this.frameColor,
    this.isSunglasses = false,
    this.rating = 4.5,
    this.description =
        'A carefully crafted frame that blends comfort with everyday style. '
        'Lightweight construction, adjustable nose pads, and scratch-resistant '
        'lenses make this a reliable pick for daily wear.',
  });
}
