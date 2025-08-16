import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketing_agent_flutter/features/auth/bloc/auth_bloc.dart';
import 'package:marketing_agent_flutter/features/auth/pages/login.dart';
import 'package:marketing_agent_flutter/features/dashboard/pages/dashboard.dart';

class DecisionPage extends StatelessWidget {
  const DecisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoggedInState) {
          return const DashboardPage();
        } else if (state is AuthInitial ||
            state is AuthErrorState ||
            state is AuthLoggedOutState) {
          return const LoginPage();
        } else {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
