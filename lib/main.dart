import 'package:df_log/df_log.dart';
import 'package:material_ui/material_ui.dart';

import 'injectable.dart';
import 'view/app_base.dart';

Future<void> main() async {
  Log.start('starting app');

  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(environment: 'prod');
  runApp(AppBase());

  final mediaQuery = MediaQueryData.fromView(WidgetsBinding.instance.platformDispatcher.views.first);
  Log.info('devicePixelRatio is ${mediaQuery.devicePixelRatio}');
  Log.info('Logical screen is ${mediaQuery.size}');
  Log.info('Physical screen is ${mediaQuery.size * mediaQuery.devicePixelRatio}');
}
