import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Screens/bottom_navigation_bar_screen.dart' as NavBar;
import 'package:dinexo/Screens/call_screen.dart';
import 'package:dinexo/Screens/chat_screen.dart';
import 'package:dinexo/Screens/main_page_screen.dart';
import 'package:dinexo/Screens/sales_report_screen.dart';
import 'package:dinexo/manager/new_orders_cubit/my_orders_cubit.dart';
import 'package:firebase_core/firebase_core.dart'; // Ensure 'flutter pub add firebase_core' has been run
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'Screens/sign_in.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';

//* Emails
// john@gmail.com


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    messaging.getToken().then((value) {
      print('Found the value $value');
    });
  }

  runApp(MyApp());
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoggedIn = false;

  check() async {
    await LocalDb.isLoggedIn().then((value) {
      setState(() {
        isLoggedIn = value;
        print(value);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    check();
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message recieved");
      print(event.notification!.body);
      final snackBar = SnackBar(content: Text(event.notification!.body!));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Notification"),
              content: Text(event.notification!.body!),
              actions: [
                TextButton(
                  child: Text("Ok"),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            );
          });
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => MyOrdersCubit()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Welcome to Flutter',
          home: isLoggedIn ? NavBar.NavigationBar() : SignIn(),
          routes: {
            //Dashboard.screen_name: (context) => Dashboard(),
            CallScreen.screen_name: (context) => CallScreen(),
            ChatScreen.screen_name: (context) => ChatScreen(),
            MainPage.screen_name: (context) => MainPage(),
            SalesReport.screen_name: (context) => SalesReport(),
            //UserMapScreen.screen_name: (context) => UserMapScreen(),
          },
        ),
      );
    });
  }
}
