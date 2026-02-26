import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:nav_state_lab/features/auth/state/auth_provider.dart';
import 'package:nav_state_lab/features/catalog/state/cart_provider.dart';
import 'package:nav_state_lab/features/auth/presentation/login_page.dart';

void main() {
  testWidgets('Utilisateur non authentifie voit la page login', (tester) async {
    final authProvider = AuthProvider();
    final router = GoRouter(
      initialLocation: '/catalog',
      refreshListenable: authProvider,
      redirect: (context, state) {
        if (!authProvider.isAuthenticated &&
            state.matchedLocation != '/login') {
          return '/login';
        }
        return null;
      },
      routes: [
        GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
        GoRoute(path: '/catalog', builder: (_, __) => const Scaffold(
          body: Center(child: Text('Catalogue')),
        )),
      ],
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: authProvider),
          ChangeNotifierProvider(create: (_) => CartProvider()),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Connexion'), findsOneWidget);
    expect(find.text('Catalogue'), findsNothing);
  });

  testWidgets('Formulaire login vide affiche erreurs', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
        ],
        child: const MaterialApp(home: LoginPage()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.text('Email obligatoire'), findsOneWidget);
  });
}