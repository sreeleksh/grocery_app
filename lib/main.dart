import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/di_injection.dart';
import 'core/theme/app_theme.dart';
import 'presentation/auth/bloc/auth_bloc.dart';
import 'presentation/auth/bloc/auth_event.dart';
import 'presentation/auth/bloc/auth_state.dart';
import 'presentation/auth/pages/login_page.dart';
import 'presentation/product/pages/product_list.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDependencies();

  runApp(
    const CncApp(),
  );
}

class CncApp extends StatelessWidget {
  const CncApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
      create: (_) => sl<AuthBloc>()
        ..add(
          const CheckAuthStatus(),
        ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CNC',
        theme: AppTheme.theme,
        home: const AppStartPage(),
      ),
    );
  }
}

class AppStartPage extends StatelessWidget {
  const AppStartPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.loading) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF00F5B5),
              ),
            ),
          );
        }

        if (state.status == AuthStatus.authenticated) {
          return const ProductListPage();
        }

        return const LoginPage();
      },
    );
  }
}
