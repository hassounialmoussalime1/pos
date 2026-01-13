import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/view/features/product/offer_section.dart';
import 'package:finsync/view/features/product/product_section.dart';
import 'package:finsync/view/features/services/widgets/custom_top_bar.dart';
import 'package:flutter/material.dart';
class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: Column(
        children: [
          const CustomTopBar(
            title: 'Products',
            subtitle: 'Manage products',
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _customButton(0, 'Products'),
                const SizedBox(width: 10),
                _customButton(1, 'Offers'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// 🔥 لا Scroll هون
          Expanded(
            child: IndexedStack(
              index: index,
              children: const [
                ProductSection(),
                OfferSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _customButton(int i, String title) {
    final isSelected = index == i;

    return InkWell(
      onTap: () {
        if (index == i) return; // ⛔ منع rebuild بلا سبب
        setState(() => index = i);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
