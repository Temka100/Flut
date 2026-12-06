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
import 'package:prak_8/blocs/home/home_bloc.dart' as _i980;
import 'package:prak_8/data/antivirus_database.dart' as _i720;
import 'package:prak_8/data/antiviruses_repository.dart' as _i1059;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i720.AppDatabase>(() => _i720.AppDatabase());
    gh.lazySingleton<_i1059.AntivirusesRepository>(
      () => _i1059.AntivirusesRepository(gh<_i720.AppDatabase>()),
    );
    gh.factory<_i980.HomeBloc>(
      () => _i980.HomeBloc(gh<_i1059.AntivirusesRepository>()),
    );
    return this;
  }
}
