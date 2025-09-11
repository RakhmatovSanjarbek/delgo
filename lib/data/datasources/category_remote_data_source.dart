import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/category_model/category_model.dart';

class CategoryRemoteDataSource {
  final Dio dio;

  CategoryRemoteDataSource(this.dio);

  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await dio.get(
        "/api/mobile-client/category",
        queryParameters: {
          "lang": "en",
        },
        options: Options(
          headers: {
            "Accept": "application/json",

          },
        ),
      );



      if (response.statusCode == 200) {
        final List data = response.data as List;
        return data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        throw Exception("❌ Failed with code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("❌ Category yuklashda xatolik: $e");
    }
  }
}

