import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taghyeer_test/providers/product_providers.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = Provider.of<ProductProvider>(context, listen: false);

    provider.fetchProducts();

    controller.addListener(() {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        if (provider.hasMore && !provider.isPaginationLoading) {
          provider.fetchProducts(loadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.products.isEmpty) {
      return const Center(child: Text("No Data Available"));
    }

    return ListView.builder(
      controller: controller,
      itemCount:
          provider.products.length + (provider.isPaginationLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.products.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final product = provider.products[index];

        return ListTile(
          leading: Image.network(
            product['thumbnail'],
            width: 50,
          ),
          title: Text(product['title']),
          subtitle: Text("\$${product['price']}"),
        );
      },
    );
  }
}
