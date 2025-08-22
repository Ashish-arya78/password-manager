import 'package:cred_manager/Models/base_mode.dart';
import 'package:cred_manager/Pages/account_list_page.dart';
import 'package:cred_manager/Pages/authentication_page.dart';
import 'package:cred_manager/Pages/set_key_page.dart';
import 'package:cred_manager/firebase_options.dart';
import 'package:cred_manager/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart' as cfs;
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  BaseModel.setFirebaseFirestoreInstance(cfs.FirebaseFirestore.instance);
  runApp(const MyApp());
  Get.changeThemeMode(ThemeMode.dark);
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          hideKeyboard(context);
        },
        child: GetMaterialApp(
          // specify the fallback locale in case an invalid locale is selected.
          enableLog: true,
          debugShowCheckedModeBanner: false,
          title: 'Cred Manager',
          color: Themes.getDarkTheme().colorScheme.background,
          theme: Themes.getLightTheme(),
          darkTheme: Themes.getDarkTheme(),
          themeMode: ThemeMode.dark,
          initialRoute: '/',
          getPages: _pages(),
        ));
  }

  void hideKeyboard(BuildContext context) {
    var currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus!.unfocus();
    }
  }

  List<GetPage> _pages() {
    return [
      GetPage(
        name: '/home',
        page: () => AccountListPage(),
      ),
      GetPage(
        name: '/',
        page: () => AuthenticationPage(),
      ),
      GetPage(
        name: '/setkey',
        page: () => SetKeyPage(),
      ),
    ];
  }
}
