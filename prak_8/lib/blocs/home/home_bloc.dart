import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../data/antiviruses_repository.dart';
import '../../models/antivirus.dart';

part 'home_event.dart';
part 'home_state.dart';

/// @injectable — DI регистрирует блок как factory
/// (новый экземпляр при каждом getIt<HomeBloc>()).
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AntivirusesRepository repository;

  HomeBloc(this.repository) : super(const HomeInitial()) {
    on<LoadAntivirusesEvent>(_onLoadAntiviruses);
  }

  Future<void> _onLoadAntiviruses(
    LoadAntivirusesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    try {
      final antiviruses = await repository.fetchAntiviruses();
      emit(HomeLoaded(antiviruses));
    } catch (e) {
      debugPrint('Ошибка загрузки списка антивирусов: $e');
      emit(const HomeError('Не удалось загрузить список антивирусов'));
    }
  }
}
