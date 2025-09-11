import 'package:delgo/data/datasources/category_remote_data_source.dart';
import 'package:delgo/data/models/category_model/category_model.dart';

class CategoryRepository{
  final CategoryRemoteDataSource categoryRemoteDataSource;

  CategoryRepository(this.categoryRemoteDataSource);

  Future<List<CategoryModel>> fetchCategories(){
    return categoryRemoteDataSource.getCategories();
  }

}