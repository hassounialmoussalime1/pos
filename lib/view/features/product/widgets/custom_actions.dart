import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:flutter/material.dart';

class CustomActions extends StatelessWidget {
  final String nameActionOne;
  final VoidCallback functionActionOne;
  final String nameActionTwo;
  final VoidCallback functionActionTwo;
  const CustomActions({
    super.key,
    required this.nameActionOne,
    required this.functionActionOne,
    required this.nameActionTwo,
    required this.functionActionTwo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _actionButton(
          title: nameActionOne,
          icon: Icons.add,
          color: AppColors.primary,
          bordered: true,
          onTap: functionActionOne,
        ),

        _actionButton(
          title: nameActionTwo,
          icon: Icons.download,
          color: Colors.grey,
          bordered: false,
          onTap: functionActionTwo,
        ),
      ],
    );
  }

  Widget _actionButton({
    required String title,
    required IconData icon,
    required Color color,
    required bool bordered,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: bordered ? Border.all(color: color) : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 6),
            Text(title, style: TextStyle(color: color)),
          ],
        ),
      ),
    );
  }
}
