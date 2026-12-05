import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'screens/admin_shell_screen.dart';
import 'screens/secret_portal_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DrsKartAdminApp());
}

class DrsKartAdminApp extends StatelessWidget {
  const DrsKartAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider()..init(),
      child: MaterialApp(
        title: "Dr's Kart Admin",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: const _RootGate(),
      ),
    );
  }
}

class _RootGate extends StatelessWidget {
  const _RootGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.isInitializing) {
      return const Scaffold(
        backgroundColor: AppColors.bg950,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: AppColors.violetLight),
              SizedBox(height: 16),
              Text(
                'Verifying Admin 2FA Session...',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }

    return auth.isAuthenticated
        ? const AdminShellScreen()
        : const SecretPortalScreen();
  }
}
