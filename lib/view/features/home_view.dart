import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/view/features/analystics/analystics_Section.dart';
import 'package:finsync/view/features/dashboard/dashbord_Section.dart';
import 'package:finsync/view/features/product/product_view.dart';
import 'package:finsync/view/features/sections/sales_transiction_section.dart';
import 'package:finsync/view/features/services/services_section.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;
  bool isSidebarHovered = false;

  final List<Map<String, dynamic>> menuItems = const [
    {'name': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'name': 'Services', 'icon': Icons.payment},
    {'name': 'Products', 'icon': Icons.shopping_cart},
    {'name': 'Sales', 'icon': Icons.attach_money},
    {'name': 'Analytics', 'icon': Icons.analytics},
  ];

  final List<Widget> sections = const [
    DashbordSection(),
    ServicesSection(),
    ProductView(),
    SalesTransictionSection(),
    AnalysticsSection(),
  ];

  final List<Map<String, dynamic>> bottomItems = const [
    {'name': 'Settings', 'icon': Icons.settings},
    {'name': 'Logout', 'icon': Icons.logout},
  ];

  @override
  Widget build(BuildContext context) {
    const collapsedWidth = 60.0;
    const expandedWidth = 240.0;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Row(
        children: [
          // ================= Sidebar =================
          MouseRegion(
            onEnter: (_) => setState(() => isSidebarHovered = true),
            onExit: (_) => setState(() => isSidebarHovered = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isSidebarHovered ? expandedWidth : collapsedWidth,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(right: BorderSide(color: Color(0xFFE7E7E7))),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // -------- Top --------
                  Column(
                    children: [
                      // Logo
                      Container(
                        height: 64,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFE7E7E7)),
                          ),
                        ),
                        child: isSidebarHovered
                            ? Image.asset('assets/images/logo.png', height: 36)
                            : Image.asset(
                                'assets/images/smal_logo.png',
                                height: 36,
                              ),
                      ),

                      const SizedBox(height: 16),

                      // Menu
                      Column(
                        children: List.generate(menuItems.length, (index) {
                          final item = menuItems[index];
                          return SidebarItem(
                            name: item['name'],
                            icon: item['icon'],
                            isExpanded: isSidebarHovered,
                            isActive: selectedIndex == index,
                            onTap: () {
                              setState(() => selectedIndex = index);
                            },
                          );
                        }),
                      ),
                    ],
                  ),

                  // -------- Bottom --------
                  Column(
                    children: bottomItems.map((item) {
                      return SidebarItem(
                        name: item['name'],
                        icon: item['icon'],
                        isExpanded: isSidebarHovered,
                        isActive: false,
                        onTap: () {},
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // ================= Main Content =================
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: sections[selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}

class SidebarItem extends StatefulWidget {
  final String name;
  final IconData icon;
  final bool isExpanded;
  final bool isActive;
  final VoidCallback onTap;

  const SidebarItem({
    super.key,
    required this.name,
    required this.icon,
    required this.isExpanded,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = isHovering || widget.isActive;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
          ), // قلل الـ padding قليلاً
          decoration: BoxDecoration(
            // ... التنسيق الخاص بك
          ),
          child: Row(
           
            mainAxisSize:
                MainAxisSize.min, // أضف هذا لضمان عدم تمدد الـ Row بلا داعي
            children: [
              Icon(
                widget.icon,
                size:
                    20, // صغر الحجم قليلاً إذا لزم الأمر ليناسب الـ 27 بكسل المتاحة
                color: highlighted ? AppColors.primary : Colors.grey[700],
              ),
              if (widget.isExpanded) ...[
                const SizedBox(width: 8), // مسافة أصغر قليلاً
                Expanded(
                  // استخدم Expanded بدلاً من Flexible لضمان التحكم في المساحة
                  child: Text(
                    widget.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      // ... الستايل الخاص بك
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
