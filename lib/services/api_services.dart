import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:infinite_locus_task/models/product_model.dart';

class ApiServices {
  static const baseUrl = "https://fakestoreapi.com";

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse("$baseUrl/products"));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    }
    else{
      throw Exception("Failed To fetch Products");
    }
  }
}
