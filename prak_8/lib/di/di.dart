import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

final getIt = GetIt.instance;

/// Регистрирует все зависимости (AppDatabase, AntivirusesRepository, HomeBloc).
/// Код регистрации генерируется в di.config.dart
@InjectableInit()
void setupDI() => getIt.init();
