import 'package:ecommerce/features/auth/data/model/product_model.dart';
import 'package:ecommerce/features/auth/home/cubit/trending_products/trending_product_cubit.dart';
import 'package:ecommerce/features/auth/home/cubit/trending_products/trending_product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class TrendingProductView extends StatefulWidget {
  const TrendingProductView({super.key});

  @override
  State<TrendingProductView> createState() => _HomeViewState();
}

class _HomeViewState extends State<TrendingProductView> {
  final TextEditingController _searchController = TextEditingController();
  //int _currentIndex = 0;

  final List<Map<String, String>> categories = const [
    {"name": "Beauty", "image": "images/beauty.png"},
    {"name": "Fashion", "image": "images/fashion.png"},
    {"name": "Kids", "image": "images/kids.jpg"},
    {"name": "Mens", "image": "images/mens.jpg"},
    {"name": "Womens", "image": "images/women.jpg"},
  ];

  final List<Widget> _pages = [
    const Center(child: Text('Home Page')),
    const Center(child: Text('Items Page')),
    const Center(child: Text('Profile Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TrendingCubit()..getTrendingProducts(),
      child: BlocBuilder<TrendingCubit, TrendingStates>(
        builder: (context, state) {

          
          if (state is TrendingLoadingState) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          
          if (state is TrendingErrorState) {
            return Scaffold(
              body: Center(child: Text(state.error)),
            );
          }

          
          if (state is TrendingSuccessState) {
            final products = state.products;

            return Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        'All Featured',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 12),

                      
                      SizedBox(
                        height: 90,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 28,
                                    backgroundImage: AssetImage(
                                      categories[index]['image']!,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(categories[index]['name']!),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Products',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.65,
                        ),
                        itemBuilder: (context, index) {
                          return _buildProductCard(products[index]);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return const Scaffold();
        },
      ),
    );
  }

  
  Widget _buildProductCard(ProductModel product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Image.network(
              product.image,
              width: double.infinity,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  product.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '₹ ${product.price}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}