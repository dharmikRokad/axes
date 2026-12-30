import 'package:axes_client/core/network/api_config.dart';
import 'package:axes_client/core/storage/secure_storage_service.dart';

/// Local secure storage contract for onboarding completion state.
abstract interface class OnboardingLocalDataSource {
  Future<bool> hasSeenOnboarding();
  Future<void> markOnboardingSeen();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  OnboardingLocalDataSourceImpl(this._storage);

  final LocalStorageService _storage;

  @override
  Future<bool> hasSeenOnboarding() async {
    final value = await _storage.read(StorageKeys.hasSeenOnboarding);
    return value == 'true';
  }

  @override
  Future<void> markOnboardingSeen() {
    return _storage.write(StorageKeys.hasSeenOnboarding, 'true');
  }
}
