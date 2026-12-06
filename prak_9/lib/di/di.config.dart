// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:prak_9/blocs/home/home_bloc.dart' as _i680;
import 'package:prak_9/data/antivirus_database.dart' as _i109;
import 'package:prak_9/data/antiviruses_repository.dart' as _i132;
import 'package:prak_9/theme/theme_cubit.dart' as _i355;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i109.AppDatabase>(() => _i109.AppDatabase());
    gh.lazySingleton<_i355.ThemeCubit>(() => _i355.ThemeCubit());
    gh.lazySingleton<_i132.AntivirusesRepository>(
      () => _i132.AntivirusesRepository(gh<_i109.AppDatabase>()),
    );
    gh.factory<_i680.HomeBloc>(
      () => _i680.HomeBloc(gh<_i132.AntivirusesRepository>()),
    );
    return this;
  }
}
