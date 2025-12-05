import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/viewmodels/news_viewmodel.dart';
import 'data/sources/news_api_service.dart';
import 'data/local/local_cache.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'presentation/screens/home_screen.dart';
import 'constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cache = await LocalCache.getInstance();
  final api = NewsApiService(API_KEY);
  runApp(MyApp(api: api, cache: cache));
}

class MyApp extends StatelessWidget {
  final NewsApiService api;
  final LocalCache cache;
  const MyApp({required this.api, required this.cache, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<NewsViewModel>(
          create: (_) => NewsViewModel(api: api, cache: cache, connectivity: Connectivity()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          scaffoldBackgroundColor: Colors.grey[200],
        ),
        home: HomeScreen(),
      ),
    );
  }
}
