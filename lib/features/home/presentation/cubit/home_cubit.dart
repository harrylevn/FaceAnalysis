import 'package:bloc/bloc.dart';
import 'package:flutter_app/features/home/domain/usecases/get_home_items_use_case.dart';
import 'package:flutter_app/features/home/presentation/cubit/home_state.dart';

/// Manages the state of the home screen.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeItemsUseCase) : super(const HomeInitial());

  final GetHomeItemsUseCase _getHomeItemsUseCase;

  /// Triggers an asynchronous load of home items.
  ///
  /// Emits [HomeLoading] → [HomeLoaded] on success, or
  /// [HomeLoading] → [HomeFailure] on error.
  void loadItems() {
    _fetchItems();
  }

  Future<void> _fetchItems() async {
    emit(const HomeLoading());
    final result = await _getHomeItemsUseCase();
    result.fold(
      (failure) => emit(HomeFailure(failure.message)),
      (items) => emit(HomeLoaded(items)),
    );
  }
}
