import 'package:equatable/equatable.dart';

// part of 'products_event.dart';
abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object> get props => [];
}

class ProductsLoadEvent extends ProductsEvent {

}