import 'package:equatable/equatable.dart';
import 'package:new_bloc_pro/model/product_model.dart';
// part of 'products_event.dart';
abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object> get props => [];
}
class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<ProductModel> products;

   ProductsLoaded({required this.products});

  
}

class ProductsErrorState extends ProductsState {
  final String message;

  ProductsErrorState({required this.message});

  
}