import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mac_store_app/provider/user_provider.dart';
import 'package:mac_store_app/views/screens/authentication_screens/login_screen.dart';
import 'package:mac_store_app/views/screens/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  //Run the flutter app wrapped in a providerScope for managing state 

  runApp(ProviderScope(child: const MyApp()));
}

// root widget of the application , a consumerWidget to consume state change
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // method to check the token and set the user data if available
  Future<void>_checkTokenAndSetUser(WidgetRef ref) async{
     // obtain an instance of shared preference for local data storage
    SharedPreferences preferences=await SharedPreferences.getInstance();
    String? token=preferences.getString('auth_token');
    String? userJson=preferences.getString('user');

   // both are available update the user state
    if(token!=null && userJson!=null){
      ref.read(userProvider.notifier).setUser(userJson);
    }else{
      ref.read(userProvider.notifier).signOut();
    }
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FutureBuilder(future:_checkTokenAndSetUser(ref), builder: (context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(
            child:CircularProgressIndicator(),
          );
        }
        final user=ref.watch(userProvider);
        return user!=null ? MainScreen() : LoginScreen();
      }),
    );
  }
}
