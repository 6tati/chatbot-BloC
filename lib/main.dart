import "package:dwm_bot/bloc/chatbot.bloc.dart";
import "package:dwm_bot/pages/chatbot.page.dart";
import "package:dwm_bot/pages/login_page.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (context)=>ChatBotBloc())
    ], child: RootView());
    
  }
}

class RootView extends StatelessWidget{
  const RootView({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => LoginPage(),
        "/bot": (context)=>ChatbotPage(),
      },
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 48, 82, 137)
      ),
    );
    
  }
}

