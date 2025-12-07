import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flash/flash.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:pokemon_sprout/helpers/styles.dart';
import 'package:pokemon_sprout/helpers/utils.dart';
import 'package:pokemon_sprout/pages/initial_page.dart';
import 'package:pokemon_sprout/routes/routes.dart';
import 'package:pokemon_sprout/widgets/buttons.dart';

void runMyApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AppComponent());
}

class AppComponent extends StatefulWidget {
  const AppComponent({super.key});

  @override
  State createState() {
    return AppComponentState();
  }
}

class AppComponentState extends State<AppComponent> {
  AppComponentState() {
    Routes.configureRoutes(FluroRouter.appRouter);
    // Singleton.configureSingleton();
  }

  @override
  void initState() {
    super.initState();
  }

  //design by https://dribbble.com/shots/6545819-Pokedex-Apps

  @override
  Widget build(BuildContext context) {
    final app = FlavorBanner(
      color: FlavorConfig.instance.color,
      location: BannerLocation.topStart,
      child: MaterialApp(
        navigatorKey: App.navigatorKey,
        title: 'Pokemon Sprout',
        debugShowCheckedModeBanner: true,

        theme: ThemeData(
          primarySwatch: UtilFunc.getMaterialColor(StyleColors.mainColorBlue),
          hintColor: UtilFunc.getMaterialColor(StyleColors.mainColorBlue),
          focusColor: UtilFunc.getMaterialColor(StyleColors.mainColorBlue),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: UtilFunc.getMaterialColor(StyleColors.mainColorBlue),
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
            ),
          ),
        ),
        onGenerateRoute: FluroRouter.appRouter.generator,
        home: const InitialPage(),
        builder: EasyLoading.init(),
      ),
    );
    return app;
  }
}

class App {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void showLoadingHUD() {
    BackButtonInterceptor.add(interceptor);
    EasyLoading.instance
      //..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.threeBounce
      ..maskType = EasyLoadingMaskType.black
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorSize = 32.0
      ..radius = 10.0
      ..backgroundColor = Colors.transparent
      ..boxShadow = <BoxShadow>[]
      ..indicatorColor = Colors.white
      ..textColor = Colors.white
      ..maskColor = Colors.green
      ..userInteractions = false
      ..dismissOnTap = false;
    EasyLoading.show();
  }

  static void hideLoadingHUD() {
    EasyLoading.dismiss();
    BackButtonInterceptor.remove(interceptor);
  }

  static bool interceptor(bool stopEvent, RouteInfo info) {
    return true;
  }

  static void showFlashToastSuccess({required BuildContext context, required String message, FlashPosition? position}) {
    _showFlashToast(context: context, message: message, position: position, backgroundColor: Colors.green, textColor: Colors.white);
  }

  static void showFlashToastError({required BuildContext context, required String message, FlashPosition? position}) {
    _showFlashToast(context: context, message: message, position: position, backgroundColor: Colors.red, textColor: Colors.white);
  }

  static void showFlashToastWarning({required BuildContext context, required String message, FlashPosition? position}) {
    _showFlashToast(
      context: context,
      message: message,
      position: position,
      backgroundColor: Colors.yellow,
      textColor: Colors.black,
      enableButtonOK: true,
    );
  }

  static void _showFlashToast({
    required BuildContext context,
    required String message,
    FlashPosition? position,
    Color? backgroundColor,
    Color? textColor,
    bool? enableButtonOK,
  }) {
    showFlash(
      context: context,
      duration: const Duration(seconds: 3),
      builder: (context, controller) {
        return Flash(
          controller: controller,
          position: position ?? FlashPosition.bottom,
          child: FlashBar(
            controller: controller,
            behavior: FlashBehavior.floating,
            backgroundColor: backgroundColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: enableButtonOK == true ? 5 : 15),
            position: position ?? FlashPosition.bottom,
            content: enableButtonOK == true
                ? Row(
                    children: [
                      Expanded(
                        child: Text(message, style: TextStyle(color: textColor)),
                      ),
                      const SizedBox(width: 10),
                      SproutButtonRoundedPrimary(text: "OK", contentPadding: const EdgeInsets.all(5), onPressed: controller.dismiss),
                    ],
                  )
                : Text(message, style: TextStyle(color: textColor)),
          ),
        );
      },
    );
  }
}
