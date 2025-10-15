import 'package:flutter/cupertino.dart';
import 'package:infinite_locus_task/models/product_model.dart';
import 'package:infinite_locus_task/services/api_services.dart';

class ProductViewModel extends ChangeNotifier {
  final ApiServices _api = ApiServices();
  List<ProductModel> _products = [];
  bool _isLoading = false;

  List<ProductModel> get products => _products;

  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    _products = await _api.fetchProducts();
    _isLoading = false;
    notifyListeners();
  }
}
