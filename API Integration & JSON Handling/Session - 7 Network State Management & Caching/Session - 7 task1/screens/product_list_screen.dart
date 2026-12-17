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

class _ProductListScreenState
    extends State<ProductListScreen> {

  static const double inrPerUnit = 83;

  List<Product> products = [];

  bool isLoading = true;

  String? errorMessage;

  String searchQuery = '';

  final TextEditingController searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  // Load products
  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      List<Product> result = await fetchProducts();

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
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
  Future<void> performSearch(String query) async {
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
      List<Product> result =
      await searchProducts(trimmedQuery);

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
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

  // Retry the same request
  Future<void> retryRequest() async {
    if (searchQuery.isEmpty) {
      await loadProducts();
    } else {
      await performSearch(searchQuery);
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
      ),

      body: Column(
        children: [

          // Search field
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

          // Product list or error screen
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
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: retryRequest,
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

                double priceInRupees =
                    product.price * inrPerUnit;

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 3,

                  child: Padding(
                    padding:
                    const EdgeInsets.all(10),

                    child: Row(
                      children: [

                        // Product image
                        Image.network(
                          product.thumbnail,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,

                          errorBuilder:
                              (context, error,
                              stackTrace) {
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
