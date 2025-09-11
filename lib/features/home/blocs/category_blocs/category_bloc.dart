import 'package:bloc/bloc.dart';
import 'package:delgo/data/models/category_model/category_model.dart';
import 'package:delgo/domain/repositories/category_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository categoryRepository;

  CategoryBloc(this.categoryRepository) : super(CategoryState.initial()){
    on<LoadCategories>((event, emit) async {
     emit(CategoryState.loading());
     try{
         final categories = await categoryRepository.fetchCategories();
         emit(CategoryState.loaded(categories));
     }catch(e, stackTrace){
       debugPrint("❌ Category yuklashda xatolik: $e");
       debugPrintStack(stackTrace: stackTrace);
        emit(CategoryState.error("Kategoriya Yuklashda Xatolik : $e"));
     }
    });
  }
}
