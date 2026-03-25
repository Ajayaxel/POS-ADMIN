import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/auth/presentation/screens/uniq_id.dart';
import 'package:pos/features/subscription/presentation/screens/subscription_screen.dart';
import 'package:pos/screens/dashboard/dashboard_screen.dart';
import 'package:pos/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_bloc.dart';

class SpalshScreen extends StatefulWidget {
  const SpalshScreen({super.key});

  @override
  State<SpalshScreen> createState() => _SpalshScreenState();
}

class _SpalshScreenState extends State<SpalshScreen> {
  @override
  void initState() {
    super.initState();
  }

  void _navigateToNext(AuthState state) async {
    if (state is Authenticated) {
      final onboardingBloc = context.read<OnboardingBloc>();
      final isShown = await onboardingBloc.isOnboardingShownUseCase.execute();
      final currentStep = await onboardingBloc.getOnboardingStepUseCase
          .execute();

      if (isShown) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      } else if (currentStep > 0) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const SubscriptionScreen()),
        );
      }
    } else if (state is Unauthenticated) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const UniqIdScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // Wait for the splash timer if needed, but here we just wait for the first auth state
        if (state is Authenticated || state is Unauthenticated) {
          Timer(const Duration(seconds: 2), () => _navigateToNext(state));
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // Top right shape
            Positioned(
              top: 0,
              right: 0,
              child: Image.asset(
                'images/spalsh/topright.png',
                width: MediaQuery.of(context).size.width * 0.4,
                fit: BoxFit.contain,
              ),
            ),
            // Bottom left shape
            Positioned(
              bottom: 0,
              left: 0,
              child: Image.asset(
                'images/spalsh/bootmleft.png',
                width: MediaQuery.of(context).size.width * 0.4,
                fit: BoxFit.contain,
              ),
            ),
            // Center text
            Center(
              child: Text(
                'POSADMIN',
                style: GoogleFonts.lato(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
