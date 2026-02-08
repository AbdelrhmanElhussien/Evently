import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/OnBording_screen/OnBordingScreen.dart';
import 'package:evently_app/auth/login/loginScreen.dart';
import 'package:evently_app/auth/login/loginscreenGoogleAuth.dart';
import 'package:evently_app/auth/register/forgttenPasswordScreen.dart';
import 'package:evently_app/auth/register/registerScreen.dart';
import 'package:evently_app/firebase_options.dart';
import 'package:evently_app/home_screen/addEvent/addEvent.dart';
import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/home_screen/opretionScreens/detailedScreen.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/provider/language_provider.dart';
import 'package:evently_app/services/sharedPref.dart';
import 'package:evently_app/util/AppTheme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await FirebaseFirestore.instance.disableNetwork(); /// todo: access data offline


  await sharedpref.init();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => AppLanguageProvider(),),
      ChangeNotifierProvider(create: (context) => appThemeProvider(),),
      ChangeNotifierProvider(create: (context) => Eventlistprovider(),),
      ChangeNotifierProvider(create: (context) => Userprovider(),),
    ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    var languageOpjProviderClass = Provider.of<AppLanguageProvider>(context);
    var themeOpjProviderClass = Provider.of<appThemeProvider>(context);
    var userProvider = Provider.of<Userprovider>(context);
    return
      MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute:loginScreen.routeName,
        routes: {
          loginscreen1.routName:(context)=>loginscreen1(),
          HomeScreen.RoutName:(context)=>HomeScreen(),
          loginScreen.routeName:(context)=>loginScreen(),
          registerScreen.routeName:(context)=>registerScreen(),
          forgetPassScreen.routeName:(context)=>forgetPassScreen(),
          addEvent.routeName:(context)=>addEvent(),
          OnboardingScreen.Onboardingscreen:(context)=>OnboardingScreen(),
          detailedScreen.routName:(context)=>detailedScreen()
  },
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(languageOpjProviderClass.appLanguage),
        theme: appTheme.lighteTheme,
        darkTheme:appTheme.darkTheme,
        themeMode: themeOpjProviderClass.appTheme,

    );
  }
}


