import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:pos/features/subscription/domain/entities/subscription_plan_entity.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_event.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_state.dart';
import 'package:pos/themes/appcolors.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    _fetchPlans();
  }

  void _fetchPlans() {
    final authState = context.read<AuthBloc>().state;
    String? uniqueId;
    if (authState is FindOrganizationSuccess) {
      uniqueId = authState.organization.uniqueId;
    } else if (authState is LoginSuccess) {
      uniqueId = authState.uniqueId;
    } else if (authState is Authenticated) {
      uniqueId = authState.uniqueId;
    }

    if (uniqueId != null) {
      context.read<SubscriptionBloc>().add(
        GetSubscriptionPlansRequested(uniqueId),
      );
    } else {
      AppToast.showError(context, "Session lost. Please try again.");
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<SubscriptionBloc, SubscriptionState>(
          listener: (context, state) {
            if (state is SubscriptionError) {
              AppToast.showError(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is SubscriptionLoading) {
              return const Center(child: AppLoader());
            }

            if (state is SubscriptionPlansLoaded) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'POS Super Admin',
                      style: GoogleFonts.lato(
                        color: AppColors.redColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'Start Your POS Journey',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.lato(
                              fontSize: isMobile ? 28 : 36,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your POS is ready — choose a plan to begin.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    isMobile
                        ? Column(
                            children: state.plans.asMap().entries.map((entry) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 20.0),
                                child: _buildCard(entry.value, entry.key),
                              );
                            }).toList(),
                          )
                        : Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1100),
                              child: IntrinsicHeight(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: state.plans.asMap().entries.map((
                                    entry,
                                  ) {
                                    return Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0,
                                        ),
                                        child: _buildCard(
                                          entry.value,
                                          entry.key,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ),
                    const SizedBox(height: 25),
                  ],
                ),
              );
            }

            if (state is SubscriptionError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _fetchPlans,
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              );
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Initializing plans...",
                    style: GoogleFonts.lato(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: _fetchPlans,
                    child: const Text("Reload"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCard(SubscriptionPlanEntity plan, int index) {
    // Colors inspired by the design screenshot
    final List<Color> bgColors = [
      const Color(0xFFFDECE9), // Launch
      const Color(0xFFEAFEEB), // Grow
      const Color(0xFFEEEAFE), // Scale
    ];

    return SubscriptionCard(
      title: plan.name,
      price: plan.price.split('.').first, // Remove .00
      currency: plan.currency,
      description:
          'Everything you need to start billing instantly and manage your daily operations with ease.',
      features: plan.features.map((f) => f.feature).toList(),
      backgroundColor: bgColors[index % bgColors.length],
      isRecommended: plan.isRecommended,
      isSelected: _selectedIndex == index,
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      },
    );
  }
}

class SubscriptionCard extends StatelessWidget {
  final String title;
  final String price;
  final String currency;
  final String description;
  final List<String> features;
  final Color backgroundColor;
  final bool isRecommended;
  final bool isSelected;
  final VoidCallback onTap;

  const SubscriptionCard({
    super.key,
    required this.title,
    required this.price,
    required this.currency,
    required this.description,
    required this.features,
    required this.backgroundColor,
    this.isRecommended = false,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: AppColors.redColor, width: 2)
              : (isRecommended
                    ? Border.all(
                        color: AppColors.redColor.withOpacity(0.5),
                        width: 1.5,
                      )
                    : null),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.15 : 0.05),
              blurRadius: isSelected ? 30 : 10,
              offset: Offset(0, isSelected ? 15 : 5),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (isRecommended)
              Positioned(
                top: -36,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF99FFB4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Recommended',
                    style: GoogleFonts.lato(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lato(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '$currency $price ',
                        style: GoogleFonts.lato(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: '/ month',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    height: 1.4,
                    color: Colors.grey[700],
                  ),
                ),
                const Divider(height: 32),
                ...features.map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Colors.green, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            feature,
                            style: GoogleFonts.lato(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Go Premium',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
