import 'package:flutter/material.dart';

import '../api_client.dart';
import '../product.dart';
import '../product_api.dart';
import '../product_cache.dart';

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

  DateTime? offlineSavedAt;

  final TextEditingController searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Load all products
  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      offlineSavedAt = null;
    });

    try {
      final result = await fetchProducts();

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
        errorMessage = null;
        updatedAt = DateTime.now();
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'Something went wrong. Please try again.';
      });
    }
  }

  // Search products with offline cache support
  Future<void> performSearch(
      String query, {
        bool forceRefresh = false,
      }) async {
    final String trimmedQuery = query.trim();
    final String searchKey = trimmedQuery.toLowerCase();

    if (trimmedQuery.isEmpty) {
      searchQuery = '';
      offlineSavedAt = null;
      await loadProducts();
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
      searchQuery = trimmedQuery;
      offlineSavedAt = null;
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
        errorMessage = null;
        offlineSavedAt = null;
        updatedAt = DateTime.now();
      });
    } on ApiException catch (e) {
      // Find cached results for this query.
      final CachedResult? cachedResult =
      ProductCache.cache[searchKey];

      if (!mounted) return;

      if (cachedResult != null) {
        // Show cached products even if older than 2 minutes.
        setState(() {
          products = cachedResult.products;
          offlineSavedAt = cachedResult.savedAt;
          isLoading = false;
          errorMessage = null;
        });
      } else {
        // No cached results available.
        setState(() {
          products = [];
          isLoading = false;
          errorMessage = e.message;
          offlineSavedAt = null;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        products = [];
        isLoading = false;
        errorMessage = 'Something went wrong. Please try again.';
        offlineSavedAt = null;
      });
    }
  }

  // Refresh current search from the API.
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

  // Search field
  Widget searchBox() {
    return Padding(
      padding: const EdgeInsets.all(15),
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
    );
  }

  // Offline banner
  Widget offlineBanner() {
    if (offlineSavedAt == null) {
      return const SizedBox.shrink();
    }

    final savedTime =
    TimeOfDay.fromDateTime(offlineSavedAt!).format(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 5,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.orange,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.wifi_off,
            color: Colors.deepOrange,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Offline: showing results saved at $savedTime',
              style: const TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Updated time
  Widget updatedTime() {
    if (updatedAt == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        left: 15,
        right: 15,
        bottom: 8,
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
    );
  }

  // Error screen
  Widget errorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 15),
            Text(
              errorMessage ?? 'Something went wrong.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: refreshCurrentSearch,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  // Loading screen
  Widget loadingView() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  // Empty screen
  Widget emptyView() {
    return const Center(
      child: Text(
        'No products found.',
        style: TextStyle(fontSize: 16),
      ),
    );
  }

  // Product card
  Widget productCard(Product product) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 7,
      ),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.thumbnail,
            width: 75,
            height: 75,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 75,
                height: 75,
                color: Colors.grey.shade200,
                child: const Icon(Icons.image_not_supported),
              );
            },
          ),
        ),
        title: Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Text(product.category),
            const SizedBox(height: 5),
            Text(
              '₹${(product.price * inrPerUnit).toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalogue'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh products',
            onPressed:
            isLoading ? null : refreshCurrentSearch,
          ),
        ],
      ),
      body: Column(
        children: [
          searchBox(),

          updatedTime(),

          offlineBanner(),

          if (isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else if (errorMessage != null)
            Expanded(
              child: errorView(),
            )
          else if (products.isEmpty)
              Expanded(
                child: emptyView(),
              )
            else
              Expanded(
                child: RefreshIndicator(
                  onRefresh: refreshCurrentSearch,
                  child: ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return productCard(products[index]);
                    },
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
