import 'package:bloc/bloc.dart';
import 'package:new_bloc_pro/bloc/products_event.dart';
import 'package:new_bloc_pro/bloc/products_state.dart';
import 'package:new_bloc_pro/service/api_service.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc() : super(ProductsInitial()) {
    on<ProductsEvent>((event, emit) async {
      emit(ProductsLoading());
      try {
        final products = await ApiService().getProducts();
        emit(ProductsLoaded(products: products));
      } catch (e) {
        emit(ProductsErrorState(message: e.toString()));
      }
    });
  }
}
