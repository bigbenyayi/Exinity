import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fxtm/features/forex/blocs/forex_bloc/forex_bloc.dart';
import 'package:fxtm/features/forex/clients/dio_client.dart';
import 'package:fxtm/features/forex/clients/forex_client/forex_client.dart';
import 'package:fxtm/features/forex/pages/forex_page.dart';
import 'package:fxtm/features/forex/repositories/forex_repository.dart';
import 'package:fxtm/features/forex/utils/mobile_socket_util.dart';
import 'package:fxtm/features/forex/utils/web_socket_util.dart';
import 'package:fxtm/themes/app_theme.dart';
import 'package:fxtm/themes/models/app_theme_data/app_theme_data.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(storageDirectory: kIsWeb
      ? HydratedStorageDirectory.web
      : HydratedStorageDirectory((await getTemporaryDirectory()).path));
  await dotenv.load(fileName: 'assets/.env');
  runApp(const FXTMApp());
}

class FXTMApp extends StatelessWidget {
  const FXTMApp({super.key});

  @override
  Widget build(BuildContext context) {
    const AppThemeData theme = AppThemeData();
    return AppTheme(
      data: theme,
      child: MaterialApp(
        title: 'FXTM Forex Tracker',
        theme: ThemeData(
          primaryColor: theme.color.primary,
          appBarTheme: AppBarTheme(
            backgroundColor: theme.color.background,
            iconTheme: IconThemeData(color: theme.color.neutral),
            titleTextStyle: TextStyle(color: theme.color.neutral, fontSize: 20.0, fontWeight: FontWeight.w600),
          ),
          scaffoldBackgroundColor: theme.color.background
        ),
        home: BlocProvider<ForexBloc>(
          create: (BuildContext context) {
            return ForexBloc(
              forexRepository: ForexRepository(forexClient: ForexClient(DioClient().dio)),
              socketUtil: kIsWeb ? WebSocketUtil() : MobileSocketUtil(),
            );
          },
          child: const ForexPage(),
        ),
      ),
    );
  }
}