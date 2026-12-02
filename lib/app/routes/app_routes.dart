/// Typed route constants for GetX named navigation.
abstract final class Routes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String forgotPasswordOtp = '/forgot-password-otp';
  static const String resetPassword = '/reset-password';
  static const String mainShell = '/main';
  static const String notifications = '/notifications';

  // AI Chat & Disclaimer
  static const String aiChatHub = '/ai-chat';
  static const String aiChatNew = '/ai-chat/new';
  static const String aiChatConversation = '/ai-chat/conversation';
  static const String aiChatHistory = '/ai-chat/history';
  static const String aiDisclaimer = '/ai-chat/disclaimer';

  // Subscription & Billing
  static const String chooseSubscription = '/subscription/choose';
  static const String upgradePlan = '/subscription/upgrade';
  static const String subscriptionDetails = '/subscription/details';
  static const String trialExpiredPaywall = '/subscription/trial-expired';

  // Tax Services
  static const String irsContact = '/tax-services/irs-contact';
  static const String nearbyIrsOffices = '/tax-services/nearby-irs';
  static const String findStateOffices = '/tax-services/find-irs';
  static const String irsOfficeDetails = '/tax-services/irs-office-details';
  static const String stateTaxAgency = '/tax-services/state-agency';
  static const String stateAgencyDetails = '/tax-services/state-details';
  static const String idmeAccount = '/tax-services/idme';
  static const String irsPaymentPortal = '/tax-services/payment-portal';
  static const String irsHelplines = '/tax-services/irs-helplines';

  // Documents & Fax
  static const String documentCategories = '/documents/categories';
  static const String folderPdfs = '/documents/folder-pdfs';
  static const String irsFormsBrowse = '/documents/irs-forms';
  static const String irsFormDetails = '/documents/irs-forms/details';
  static const String pdfEditor = '/documents/pdf-editor';
  static const String sendFax = '/fax/send';
  static const String faxSelectDocument = '/fax/select-document';
  static const String faxPreviewEdit = '/fax/preview-edit';
  static const String faxAddDetails = '/fax/add-details';
  static const String faxSending = '/fax/sending';
  static const String faxSent = '/fax/sent';
  static const String faxFailedRetry = '/fax/failed-retry';
  static const String faxHistory = '/fax/history';
  static const String faxDetails = '/fax/details';

  // Articles, Profile & Support
  static const String articles = '/articles';
  static const String articleDetails = '/articles/details';
  static const String editProfile = '/profile/edit';
  static const String dataPrivacy = '/profile/data-privacy';
  static const String deleteAccount = '/profile/delete-account';
  static const String accountDeleted = '/profile/account-deleted';
  static const String helpFaqs = '/support/help-faqs';
  static const String contactSupport = '/support/contact';
  static const String supportRequestSent = '/support/request-sent';
  static const String termsConditions = '/legal/terms';
  static const String privacyPolicy = '/legal/privacy';
}
