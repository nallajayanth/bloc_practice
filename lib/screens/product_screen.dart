import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_bloc_pro/bloc/products_bloc.dart';
import 'package:new_bloc_pro/bloc/products_state.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Screen')),
      body: BlocConsumer<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoading) {
            return CircularProgressIndicator();
          } else if (state is ProductsErrorState) {
            return Text(state.message);
          } else if (state is ProductsLoaded) {
            final products = state.products;
            return ListView.builder(
              itemBuilder: (context, index) {
                final singleProducts = products[index];
                return ListTile(
                  title: Text(singleProducts.title),
                  subtitle: Text(singleProducts.description),
                );
              },
            );
          }
          return Text('No Products Found');
        },
        listener: (context, state) {
          if (state is ProductsErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
      ),
    );
  }
}
