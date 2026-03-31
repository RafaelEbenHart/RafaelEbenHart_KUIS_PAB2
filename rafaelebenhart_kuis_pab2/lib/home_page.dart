import 'package:flutter/material.dart';
import 'api_services/rafaeleh_api_services.dart';
import 'models/rafaeleh_product_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Products>> _futureProducts;
  bool _showOnlyExpensive = false;

  @override
  void initState() {
    super.initState();
    _futureProducts = ApiServices().gtAllProducts();
  }

  void _toggleFilter() {
    setState(() {
      _showOnlyExpensive = !_showOnlyExpensive;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk'),
        actions: [
          IconButton(
            icon: Icon(
              _showOnlyExpensive ? Icons.filter_alt : Icons.filter_alt_outlined,
            ),
            color: _showOnlyExpensive ? Colors.yellow : null,
            tooltip: _showOnlyExpensive ? 'Filter Mahalan' : 'Tampilkan Semua',
            onPressed: _toggleFilter,
          ),
        ],
      ),
      body: FutureBuilder<List<Products>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final products = snapshot.data ?? [];
          final filtered = _showOnlyExpensive
              ? products.where((p) => p.isExpensive).toList()
              : products;

          if (filtered.isEmpty) {
            return const Center(child: Text('Tidak ada produk yang sesuai.'));
          }

          return ListView.builder(
            itemCount: filtered.length,
            padding: const EdgeInsets.all(8),
            itemBuilder: (context, index) {
              final product = filtered[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: Image.network(
                    product.image,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.broken_image),
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.category.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.getShortTitle(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: product.isExpensive
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: product.isExpensive
                              ? Colors.red
                              : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            'Rating: ${product.rating.rate.toStringAsFixed(1)}',
                          ),
                          const SizedBox(width: 12),
                          Text('Count: ${product.rating.count}'),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
