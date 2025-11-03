import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../data/models/category_model.dart';
import '../../data/providers/product_provider.dart';
import '../../ui/widgets/category_chip.dart';
import '../../ui/widgets/error_message.dart';
import '../../ui/widgets/loading_indicator.dart';
import '../../ui/widgets/product_card.dart';
import '../../app_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  int _selectedTabIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _selectedTabIndex = index;
    });

    switch (index) {
      case 0:
        // Home - do nothing
        break;
      case 1:
        Navigator.of(context).pushNamed(AppRouter.wishlist);
        break;
      case 2:
        Navigator.of(context).pushNamed(AppRouter.cart);
        break;
      case 3:
        Navigator.of(context).pushNamed(AppRouter.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    Widget bodyContent;

    if (productProvider.isLoading) {
      bodyContent = const Center(child: LoadingIndicator());
    } else if (productProvider.error != null) {
      bodyContent = Center(
        child: ErrorMessage(
          message: productProvider.error!,
          onRetry: productProvider.loadData,
        ),
      );
    } else {
      final categories = productProvider.categories;
      final filteredProducts = productProvider.filteredProducts;

      bodyContent = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(productProvider),
          const SizedBox(height: 12),
          _buildCategoryList(categories, productProvider),
          const SizedBox(height: 12),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _getGridCount(context),
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.65,
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return ProductCard(
                          product: product,
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              AppRouter.productDetails,
                              arguments: {'productId': product.id},
                            );
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: bodyContent,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        onTap: _onTabSelected,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  int _getGridCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 6;
    if (width > 900) return 4;
    if (width > 600) return 3;
    return 2;
  }

  Widget _buildSearchBar(ProductProvider productProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    productProvider.updateSearchQuery('');
                  },
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: (value) {
          productProvider.updateSearchQuery(value);
        },
      ),
    );
  }

  Widget _buildCategoryList(
    List<CategoryModel> categories,
    ProductProvider productProvider,
  ) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: CategoryChip(
                category: null,
                isSelected:
                    productProvider.filteredProducts.length ==
                    productProvider.products.length,
                onSelected: () => productProvider.selectCategory(null),
              ),
            );
          }
          final category = categories[index - 1];
          final isSelected = productProvider.filteredProducts.every(
            (p) => p.category == category.name,
          );
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CategoryChip(
              category: category,
              isSelected: isSelected,
              onSelected: () => productProvider.selectCategory(category.name),
            ),
          );
        },
      ),
    );
  }
}
