import 'package:dio/dio.dart';
import 'package:new_bloc_pro/model/product_model.dart';

class ApiService {
  final Dio dio = Dio();
  Future<List<ProductModel>> getProducts() async {
    final result = await dio.get("https://fakestoreapi.com/products");
    try {
      if (result.statusCode == 200) {
        List<ProductModel> products = (result.data as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();
        return products;
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      throw Exception("Failed to load products: $e");
    }
  }
}