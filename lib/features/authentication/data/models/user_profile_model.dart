/// Domain model representing the authenticated user profile.
class UserProfileModel {
  const UserProfileModel({
    required this.id,
    required this.fullName,
    required this.firstName,
    required this.email,
    required this.phoneCode,
    required this.phoneNumber,
    required this.avatarAsset,
    required this.isTrialActive,
    required this.trialTimeRemaining,
  });

  final String id;
  final String fullName;
  final String firstName;
  final String email;
  final String phoneCode;
  final String phoneNumber;
  final String avatarAsset;
  final bool isTrialActive;
  final String trialTimeRemaining;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    final fullName = (json['full_name'] as String?) ?? 'Shahzaib';
    return UserProfileModel(
      id: (json['id'] as String?) ?? '',
      fullName: fullName,
      firstName: (json['first_name'] as String?) ?? fullName.split(' ').first,
      email: (json['email'] as String?) ?? '',
      phoneCode: (json['phone_code'] as String?) ?? '+27',
      phoneNumber: (json['phone_number'] as String?) ?? '',
      avatarAsset: (json['avatar_asset'] as String?) ?? '',
      isTrialActive: (json['is_trial_active'] as bool?) ?? true,
      trialTimeRemaining:
          (json['trial_time_remaining'] as String?) ?? '23h 45m left',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'first_name': firstName,
      'email': email,
      'phone_code': phoneCode,
      'phone_number': phoneNumber,
      'avatar_asset': avatarAsset,
      'is_trial_active': isTrialActive,
      'trial_time_remaining': trialTimeRemaining,
    };
  }
}
