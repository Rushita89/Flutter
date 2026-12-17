import 'package:flutter/material.dart';

import '../product.dart';
import '../product_api.dart';
import '../api_client.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() =>
      _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  static const double inrPerUnit = 83;

  List<Product> products = [];

  bool isLoading = true;

  String? errorMessage;

  String searchQuery = '';

  DateTime? updatedAt;

  final TextEditingController searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  // Load all products
  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await fetchProducts();

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
        updatedAt = DateTime.now();
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // Search products
  Future<void> performSearch(
      String query, {
        bool forceRefresh = false,
      }) async {
    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      setState(() {
        searchQuery = '';
      });

      await loadProducts();
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
      searchQuery = trimmedQuery;
    });

    try {
      final result = await searchProducts(
        trimmedQuery,
        forceRefresh: forceRefresh,
      );

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
        updatedAt = DateTime.now();
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // Refresh current search without using cache
  Future<void> refreshCurrentSearch() async {
    if (searchQuery.isEmpty) {
      await loadProducts();
    } else {
      await performSearch(
        searchQuery,
        forceRefresh: true,
      );
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalogue'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh products',
            onPressed: isLoading ? null : refreshCurrentSearch,
          ),
        ],
      ),

      body: Column(
        children: [
          // Search box
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: searchController,

              onSubmitted: (value) {
                performSearch(value);
              },

              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    performSearch('');
                  },
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Last updated time
          if (updatedAt != null)
            Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                bottom: 10,
              ),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Updated at ${TimeOfDay.fromDateTime(updatedAt!).format(context)}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),

          // Loading, Error, Empty or Product List
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )

                : errorMessage != null
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 80,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: refreshCurrentSearch,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            )

                : products.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [
                  const Icon(
                    Icons.search_off,
                    size: 80,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'No products found for "$searchQuery"',
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 17,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )

                : ListView.builder(
              itemCount: products.length,

              itemBuilder: (context, index) {
                final product = products[index];

                final double priceInRupees =
                    product.price * inrPerUnit;

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 3,

                  child: Padding(
                    padding: const EdgeInsets.all(10),

                    child: Row(
                      children: [
                        // Product image
                        Image.network(
                          product.thumbnail,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,

                          errorBuilder:
                              (context, error, stackTrace) {
                            return const SizedBox(
                              width: 100,
                              height: 100,
                              child: Icon(
                                Icons.image_not_supported,
                                size: 40,
                              ),
                            );
                          },
                        ),

                        const SizedBox(width: 15),

                        // Product details
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [
                              Text(
                                product.title,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                'Price: ₹${priceInRupees.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.green,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                'Category: ${product.category}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
