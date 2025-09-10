import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/network/api_client.dart';
import 'package:delgo/core/service/auth_service.dart';
import 'package:delgo/data/datasources/auth_remote_data_source.dart';
import 'package:delgo/data/repositories/auth_repository_impl.dart';
import 'package:delgo/features/auth/bloc/auth_bloc.dart';
import 'package:delgo/features/auth/pages/confirm_code_page.dart';
import 'package:delgo/features/auth/pages/enter_phone_page.dart';
import 'package:delgo/features/auth/pages/enter_user_info_page.dart';
import 'package:delgo/features/dashboard/pages/dashboard_page.dart';
import 'package:delgo/features/on_boarding/pages/on_boarding_page.dart';
import 'package:delgo/features/splash/pages/splash_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async{
  final apiClient = ApiClient();
  final dataSource = AuthRemoteDataSource(apiClient);
  final repository = AuthRepositoryImpl(dataSource);

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final AuthRepositoryImpl repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=>AuthBloc(repository)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Delgo',
        initialRoute: "/splash",
        navigatorKey: AuthService.navigatorKey,
        routes: {
          "/splash": (context) => SplashPage(),
          "/login": (context) => EnterPhonePage(),
          "/register": (context) {
            final phone = ModalRoute.of(context)!.settings.arguments as String;
            return EnterUserInfoPage(phoneNumber: phone);
          },
          "/verify": (context) {
            final phone = ModalRoute.of(context)!.settings.arguments as String;
            return ConfirmCodePage(phoneNumber: phone);
          },
          "/on_boarding": (context) => OnBoardingPage(),
          "/dashboard": (context) => DashboardPage(),
        },
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          fontFamily: Constants.exo,
        ),
        home: SplashPage(),
      ),
    );
  }
}
