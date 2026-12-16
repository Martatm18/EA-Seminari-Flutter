import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'providers/authors_provider.dart';
import 'providers/books_provider.dart';
import 'providers/chat_provider.dart';
import 'screens/author_detail_screen.dart';
import 'screens/author_form_screen.dart';
import 'screens/book_detail_screen.dart';
import 'screens/book_form_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BooksProvider()..loadBooks()),
        ChangeNotifierProvider(create: (_) => AuthorsProvider()..loadAuthors()),
        ChangeNotifierProvider(create: (_) => ChatProvider()..loadMessages()),
      ],
      child: GetMaterialApp(
        title: 'Backoffice Autores y Libros',
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('es'),
          Locale('en'),
        ],
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
        ),
        initialRoute: '/',
        getPages: [
          GetPage(name: '/', page: () => const HomeScreen()),
          GetPage(name: '/chat', page: () => const ChatScreen()),
          GetPage(name: '/books/new', page: () => const BookFormScreen()),
          GetPage(name: '/books/:id/edit', page: () => const BookFormScreen()),
          GetPage(name: '/books/:id', page: () => const BookDetailScreen()),
          GetPage(name: '/authors/new', page: () => const AuthorFormScreen()),
          GetPage(name: '/authors/:id/edit', page: () => const AuthorFormScreen()),
          GetPage(name: '/authors/:id', page: () => const AuthorDetailScreen()),
        ],
      ),
    );
  }
}
