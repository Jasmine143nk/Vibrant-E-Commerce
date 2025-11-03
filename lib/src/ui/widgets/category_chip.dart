import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/colors.dart';
import '../../data/models/category_model.dart';

class CategoryChip extends StatelessWidget {
  final CategoryModel? category;
  final bool isSelected;
  final VoidCallback onSelected;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final label = category?.name ?? 'All';
    final iconUrl = category?.iconUrl;

    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconUrl != null && iconUrl.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: SvgPicture.network(
                iconUrl,
                height: 20,
                width: 20,
                colorFilter: ColorFilter.mode(
                  isSelected ? Colors.white : AppColors.primary,
                  BlendMode.srcIn,
                ),
                placeholderBuilder: (context) => const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 1.5),
                ),
              ),
            ),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (value) {
        if (value) onSelected();
      },
      selectedColor: AppColors.primary,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.primary,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
