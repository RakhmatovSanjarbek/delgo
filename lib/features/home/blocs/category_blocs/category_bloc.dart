import 'package:bloc/bloc.dart';
import 'package:delgo/domain/category_enties/category_entity.dart';
import 'package:delgo/domain/repositories/category_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository categoryRepository;

  CategoryBloc(this.categoryRepository) : super(const CategoryState.initial()) {
    on<LoadCategories>(
          (event, emit) async {
        emit(CategoryState.loading());
        try {
          final categories = await categoryRepository.getCategories();
          emit(CategoryState.loaded(categories));
        } catch (e, stackTrace) {
          emit( CategoryState.error("Kategoriya yuklashda xatolik"));
          debugPrint("❌ Category yuklashda xatolik: $e");
          debugPrintStack(stackTrace: stackTrace);
        }
      },
    );
  }
}
