import '../../../../core/constants/app_assets.dart';

/// Domain model representing the authenticated user profile.
class UserProfileModel {
  static const empty = UserProfileModel(
    id: '',
    fullName: '',
    firstName: '',
    email: '',
    phoneCode: '+27',
    phoneNumber: '',
    avatarAsset: AppAssets.userAvatar,
    isTrialActive: false,
    trialTimeRemaining: '',
  );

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

  UserProfileModel copyWith({String? trialTimeRemaining}) {
    return UserProfileModel(
      id: id,
      fullName: fullName,
      firstName: firstName,
      email: email,
      phoneCode: phoneCode,
      phoneNumber: phoneNumber,
      avatarAsset: avatarAsset,
      isTrialActive: isTrialActive,
      trialTimeRemaining: trialTimeRemaining ?? this.trialTimeRemaining,
    );
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    final fullName =
        (json['fullName'] as String?) ?? (json['full_name'] as String?) ?? '';
    final avatar =
        (json['avatarUrl'] as String?) ??
        (json['avatar_url'] as String?) ??
        (json['avatar'] as String?) ??
        (json['avatar_asset'] as String?) ??
        '';
    return UserProfileModel(
      id: json['id']?.toString() ?? '',
      fullName: fullName,
      firstName:
          (json['firstName'] as String?) ??
          (json['first_name'] as String?) ??
          (fullName.isEmpty ? '' : fullName.split(' ').first),
      email: (json['email'] as String?) ?? '',
      phoneCode:
          (json['phoneCode'] as String?) ??
          (json['phone_code'] as String?) ??
          '+27',
      phoneNumber:
          (json['phone'] as String?) ??
          (json['phoneNumber'] as String?) ??
          (json['phone_number'] as String?) ??
          '',
      avatarAsset: avatar.isEmpty ? AppAssets.userAvatar : avatar,
      isTrialActive:
          (json['isTrialActive'] as bool?) ??
          (json['is_trial_active'] as bool?) ??
          false,
      trialTimeRemaining:
          (json['trialTimeRemaining'] as String?) ??
          (json['trial_time_remaining'] as String?) ??
          '',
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
