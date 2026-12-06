import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'routes.dart';
import 'blocs/home/home_bloc.dart';
import 'di/di.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/detail_page.dart';
import 'pages/profile_page.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider_android/path_provider_android.dart';

import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    PathProviderAndroid.registerWith();
  }

  setupDI();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Map<String, dynamic> _getArguments(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map<String, dynamic>) {
      return arguments;
    }
    return <String, dynamic>{};
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => MaterialApp(
          title: 'AVpedia',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          initialRoute: AppRoutes.loading,
          routes: {
            AppRoutes.loading: (context) => const LoadingPage(),
            AppRoutes.login: (context) => const LoginPage(),
            AppRoutes.register: (context) => const RegisterPage(),
            AppRoutes.home: (context) {
              final arguments = _getArguments(context);
              return BlocProvider(
                create: (_) => getIt<HomeBloc>()..add(const LoadAntivirusesEvent()),
                child: HomePage(
                  name: arguments['name'] as String? ?? 'Пользователь',
                  email: arguments['email'] as String? ?? '',
                ),
              );
            },
            AppRoutes.detail: (context) => const DetailPage(),
            AppRoutes.profile: (context) {
              final arguments = _getArguments(context);
              return ProfilePage(
                name: arguments['name'] as String? ?? 'Пользователь',
                email: arguments['email'] as String? ?? '',
              );
            },
          },
        ),
      ),
    );
  }
}
