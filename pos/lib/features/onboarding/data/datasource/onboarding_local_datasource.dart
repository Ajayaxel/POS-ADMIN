import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingLocalDataSource {
  Future<void> saveCompletedStep(int step);
  Future<int> getCompletedStep();
  Future<void> setOnboardingShown();
  Future<bool> isOnboardingShown();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _stepKey = 'onboarding_completed_step';

  OnboardingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveCompletedStep(int step) async {
    await sharedPreferences.setInt(_stepKey, step);
  }

  @override
  Future<int> getCompletedStep() async {
    return sharedPreferences.getInt(_stepKey) ?? 0;
  }

  @override
  Future<void> setOnboardingShown() async {
    await sharedPreferences.setBool('is_onboarding_shown', true);
  }

  @override
  Future<bool> isOnboardingShown() async {
    return sharedPreferences.getBool('is_onboarding_shown') ?? false;
  }
}
