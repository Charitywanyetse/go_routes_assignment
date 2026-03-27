import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screen/home_screen.dart';
import 'screen/about_screen.dart';
import 'screen/contact_screen.dart';
import 'screen/product_screen.dart';
import 'screen/search_screen.dart';
import 'screen/login_screen.dart';
import 'services/auth_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final GoRouter _router = GoRouter(
    initialLocation: '/',
    
    redirect: (context, state) {
      final isLoggedIn = AuthService.isLoggedIn;
      final isLoggingIn = state.matchedLocation == '/login';
      
      if (!isLoggedIn && !isLoggingIn) {
        return '/login';
      }
      
      if (isLoggedIn && isLoggingIn) {
        return '/';
      }
      
      return null;
    },
    
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),  
      ),
      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutScreen(),  
      ),
      GoRoute(
        path: '/contact',
        builder: (context, state) => const ContactScreen(),  
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),  
      ),
      GoRoute(
        path: '/product/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProductScreen(productId: id);
        },
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) {
          final query = state.uri.queryParameters['q'] ?? '';
          return SearchScreen(query: query);
        },
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'go_router Demo - All Exercises',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}