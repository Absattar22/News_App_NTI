import 'package:cubit/cubit/news_cubit.dart';
import 'package:cubit/data/services/news_service.dart';
import 'package:cubit/ui/news_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit(NewsService())..fetchNews(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News App',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
        ),
        home: const NewsListScreen(),
      ),
    );
  }
}
