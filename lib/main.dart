import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/network/api_client.dart';
import 'package:delgo/data/datasources/auth_remote_data_source.dart';
import 'package:delgo/data/datasources/category_remote_data_source.dart';
import 'package:delgo/data/repositories/auth_repository_impl.dart';
import 'package:delgo/data/repositories/category_repository_impl/category_repository_impl.dart';
import 'package:delgo/domain/repositories/category_repository.dart';
import 'package:delgo/features/auth/bloc/auth_bloc.dart';
import 'package:delgo/features/auth/pages/confirm_code_page.dart';
import 'package:delgo/features/auth/pages/enter_phone_page.dart';
import 'package:delgo/features/auth/pages/enter_user_info_page.dart';
import 'package:delgo/features/dashboard/pages/dashboard_page.dart';
import 'package:delgo/features/home/blocs/category_blocs/category_bloc.dart';
import 'package:delgo/features/on_boarding/pages/on_boarding_page.dart';
import 'package:delgo/features/splash/pages/splash_page.dart';
import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final apiClient = ApiClient();

  // Auth uchun
  final authDataSource = AuthRemoteDataSource(apiClient);
  final authRepository = AuthRepositoryImpl(authDataSource);

  // Category uchun
  final categoryDataSource = CategoryRemoteDataSource(apiClient);
  final categoryRepository = CategoryRepositoryImpl(categoryDataSource);

  runApp(
    MyApp(
      authRepository: authRepository,
      categoryRepository: categoryRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepositoryImpl authRepository;
  final CategoryRepositoryImpl categoryRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.categoryRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(authRepository)),
        BlocProvider(
          create: (_) =>
          CategoryBloc(categoryRepository)..add(const CategoryEvent.loadCategories()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Delgo',
        initialRoute: "/splash",
        routes: {
          "/splash": (context) => const SplashPage(),
          "/login": (context) => const EnterPhonePage(),
          "/register": (context) {
            final phone = ModalRoute.of(context)!.settings.arguments as String;
            return EnterUserInfoPage(phoneNumber: phone);
          },
          "/verify": (context) {
            final phone = ModalRoute.of(context)!.settings.arguments as String;
            return ConfirmCodePage(phoneNumber: phone);
          },
          "/on_boarding": (context) => const OnBoardingPage(),
          "/dashboard": (context) => const DashboardPage(),
        },
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          fontFamily: Constants.exo,
        ),
        home: const SplashPage(),
      ),
    );
  }
}