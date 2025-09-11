import 'package:delgo/data/datasources/category_remote_data_source.dart';
import 'package:delgo/domain/category_enties/category_entity.dart';
import 'package:delgo/domain/repositories/category_repository.dart';
import 'package:flutter/foundation.dart';

import '../../models/category_model/category_model.dart';



class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource categoryRemoteDataSource;

  CategoryRepositoryImpl(this.categoryRemoteDataSource);

  @override
  Future<List<CategoryEntity>> getCategories() async {
    try {
      final rawList = await categoryRemoteDataSource.getCategories();
      debugPrint("📌 Kategoriya JSON: $rawList"); // <-- qo‘shing

      return rawList.map((e) {
        if (e is Map<String, dynamic>) {
          return CategoryModel.fromJson(e).toEntity();
        } else {
          throw Exception("Kategoriya element noto‘g‘ri formatda: $e");
        }
      }).toList();
    } catch (e, stack) {
      debugPrint("❌ Category yuklashda xatolik: $e");
      debugPrint("📌 StackTrace: $stack");
      throw Exception("Category yuklashda muammo bor");
    }
  }
}
