import 'package:get/get.dart';

import '../../features/ai_chat/presentation/bindings/ai_chat_binding.dart';
import '../../features/ai_chat/presentation/pages/ai_chat_conversation_view.dart';
import '../../features/ai_chat/presentation/pages/ai_chat_history_view.dart';
import '../../features/ai_chat/presentation/pages/ai_chat_hub_view.dart';
import '../../features/ai_chat/presentation/pages/ai_chat_new_view.dart';
import '../../features/ai_chat/presentation/pages/ai_disclaimer_view.dart';
import '../../features/articles/presentation/bindings/articles_binding.dart';
import '../../features/articles/presentation/pages/article_details_view.dart';
import '../../features/articles/presentation/pages/articles_view.dart';
import '../../features/authentication/presentation/bindings/auth_binding.dart';
import '../../features/authentication/presentation/pages/forgot_password_email_view.dart';
import '../../features/authentication/presentation/pages/forgot_password_otp_view.dart';
import '../../features/authentication/presentation/pages/login_view.dart';
import '../../features/authentication/presentation/pages/register_view.dart';
import '../../features/authentication/presentation/pages/reset_password_view.dart';
import '../../features/authentication/presentation/pages/verify_email_view.dart';
import '../../features/documents/presentation/bindings/documents_binding.dart';
import '../../features/documents/presentation/pages/document_categories_view.dart';
import '../../features/documents/presentation/pages/folder_pdfs_view.dart';
import '../../features/documents/presentation/pages/irs_form_details_view.dart';
import '../../features/documents/presentation/pages/irs_forms_browse_view.dart';
import '../../features/documents/presentation/pages/pdf_editor_view.dart';
import '../../features/fax/presentation/bindings/fax_binding.dart';
import '../../features/fax/presentation/pages/fax_add_details_view.dart';
import '../../features/fax/presentation/pages/fax_details_view.dart';
import '../../features/fax/presentation/pages/fax_failed_retry_view.dart';
import '../../features/fax/presentation/pages/fax_history_view.dart';
import '../../features/fax/presentation/pages/fax_preview_edit_view.dart';
import '../../features/fax/presentation/pages/fax_select_document_view.dart';
import '../../features/fax/presentation/pages/fax_sending_view.dart';
import '../../features/fax/presentation/pages/fax_sent_view.dart';
import '../../features/fax/presentation/pages/send_fax_view.dart';
import '../../features/main_shell/presentation/bindings/main_shell_binding.dart';
import '../../features/main_shell/presentation/pages/main_shell_view.dart';
import '../../features/notifications/presentation/bindings/notifications_binding.dart';
import '../../features/notifications/presentation/pages/notifications_view.dart';
import '../../features/onboarding/presentation/bindings/onboarding_binding.dart';
import '../../features/onboarding/presentation/pages/splash_view.dart';
import '../../features/onboarding/presentation/pages/welcome_view.dart';
import '../../features/profile/presentation/bindings/profile_binding.dart';
import '../../features/profile/presentation/pages/account_deleted_view.dart';
import '../../features/profile/presentation/pages/data_privacy_view.dart';
import '../../features/profile/presentation/pages/delete_account_view.dart';
import '../../features/profile/presentation/pages/edit_profile_view.dart';
import '../../features/subscription/presentation/bindings/subscription_binding.dart';
import '../../features/subscription/presentation/pages/choose_subscription_view.dart';
import '../../features/subscription/presentation/pages/subscription_details_view.dart';
import '../../features/subscription/presentation/pages/trial_expired_paywall_view.dart';
import '../../features/subscription/presentation/pages/upgrade_plan_view.dart';
import '../../features/support/presentation/bindings/support_binding.dart';
import '../../features/support/presentation/pages/contact_support_view.dart';
import '../../features/support/presentation/pages/help_faqs_view.dart';
import '../../features/support/presentation/pages/legal_document_view.dart';
import '../../features/support/presentation/pages/support_request_sent_view.dart';
import '../../features/tax_services/presentation/bindings/tax_services_binding.dart';
import '../../features/tax_services/presentation/pages/find_irs_offices_view.dart';
import '../../features/tax_services/presentation/pages/idme_account_view.dart';
import '../../features/tax_services/presentation/pages/irs_contact_view.dart';
import '../../features/tax_services/presentation/pages/irs_helplines_view.dart';
import '../../features/tax_services/presentation/pages/irs_office_details_view.dart';
import '../../features/tax_services/presentation/pages/irs_payment_portal_view.dart';
import '../../features/tax_services/presentation/pages/nearby_irs_offices_view.dart';
import '../../features/tax_services/presentation/pages/state_agency_details_view.dart';
import '../../features/tax_services/presentation/pages/state_tax_agency_select_view.dart';
import 'app_routes.dart';

/// Declarative GetPage registry binding each route to its MVC module.
abstract final class AppPages {
  static const String initial = Routes.splash;

  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: OnboardingBinding(),
    ),
    GetPage<void>(
      name: Routes.welcome,
      page: () => const WelcomeView(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage<void>(
      name: Routes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.verifyEmail,
      page: () => const VerifyEmailView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.forgotPassword,
      page: () => const ForgotPasswordEmailView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.forgotPasswordOtp,
      page: () => const ForgotPasswordOtpView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.resetPassword,
      page: () => const ResetPasswordView(),
      binding: AuthBinding(),
    ),
    GetPage<void>(
      name: Routes.mainShell,
      page: () => const MainShellView(),
      binding: MainShellBinding(),
    ),
    GetPage<void>(
      name: Routes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),

    // AI Chat & Disclaimer
    GetPage<void>(
      name: Routes.aiChatHub,
      page: () => const AiChatHubView(),
      binding: AiChatBinding(),
    ),
    GetPage<void>(
      name: Routes.aiChatNew,
      page: () => const AiChatNewView(),
      binding: AiChatBinding(),
    ),
    GetPage<void>(
      name: Routes.aiChatConversation,
      page: () => const AiChatConversationView(),
      binding: AiChatBinding(),
    ),
    GetPage<void>(
      name: Routes.aiChatHistory,
      page: () => const AiChatHistoryView(),
      binding: AiChatBinding(),
    ),
    GetPage<void>(
      name: Routes.aiDisclaimer,
      page: () => const AiDisclaimerView(),
      binding: AiDisclaimerPageBinding(),
    ),

    // Subscription & Billing
    GetPage<void>(
      name: Routes.chooseSubscription,
      page: () => const ChooseSubscriptionView(),
      binding: SubscriptionBinding(),
    ),
    GetPage<void>(
      name: Routes.upgradePlan,
      page: () => const UpgradePlanView(),
      binding: SubscriptionBinding(),
    ),
    GetPage<void>(
      name: Routes.subscriptionDetails,
      page: () => const SubscriptionDetailsView(),
      binding: SubscriptionBinding(),
    ),
    GetPage<void>(
      name: Routes.trialExpiredPaywall,
      page: () => const TrialExpiredPaywallView(),
      binding: SubscriptionBinding(),
    ),

    // Tax Services
    GetPage<void>(
      name: Routes.irsContact,
      page: () => const IrsContactView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.nearbyIrsOffices,
      page: () => const NearbyIrsOfficesView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.findStateOffices,
      page: () => const FindIrsOfficesView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.irsOfficeDetails,
      page: () => const IrsOfficeDetailsView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.stateTaxAgency,
      page: () => const StateTaxAgencySelectView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.stateAgencyDetails,
      page: () => const StateAgencyDetailsView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.idmeAccount,
      page: () => const IdmeAccountView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.irsPaymentPortal,
      page: () => const IrsPaymentPortalView(),
      binding: TaxServicesBinding(),
    ),
    GetPage<void>(
      name: Routes.irsHelplines,
      page: () => const IrsHelplinesView(),
      binding: TaxServicesBinding(),
    ),

    // Documents & IRS Forms & PDF Editor
    GetPage<void>(
      name: Routes.documentCategories,
      page: () => const DocumentCategoriesView(),
      binding: DocumentsBinding(),
    ),
    GetPage<void>(
      name: Routes.folderPdfs,
      page: () => const FolderPdfsView(),
      binding: DocumentsBinding(),
    ),
    GetPage<void>(
      name: Routes.irsFormsBrowse,
      page: () => const IrsFormsBrowseView(),
      binding: DocumentsBinding(),
    ),
    GetPage<void>(
      name: Routes.irsFormDetails,
      page: () => const IrsFormDetailsView(),
      binding: DocumentsBinding(),
    ),
    GetPage<void>(
      name: Routes.pdfEditor,
      page: () => const PdfEditorView(),
      binding: DocumentsBinding(),
    ),

    // Fax Complete Workflow
    GetPage<void>(
      name: Routes.sendFax,
      page: () => const SendFaxView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxSelectDocument,
      page: () => const FaxSelectDocumentView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxPreviewEdit,
      page: () => const FaxPreviewEditView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxAddDetails,
      page: () => const FaxAddDetailsView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxSending,
      page: () => const FaxSendingView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxSent,
      page: () => const FaxSentView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxFailedRetry,
      page: () => const FaxFailedRetryView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxHistory,
      page: () => const FaxHistoryView(),
      binding: FaxBinding(),
    ),
    GetPage<void>(
      name: Routes.faxDetails,
      page: () => const FaxDetailsView(),
      binding: FaxBinding(),
    ),

    // Articles, Profile & Support
    GetPage<void>(
      name: Routes.articles,
      page: () => const ArticlesView(),
      binding: ArticlesBinding(),
    ),
    GetPage<void>(
      name: Routes.articleDetails,
      page: () => const ArticleDetailsView(),
      binding: ArticlesBinding(),
    ),
    GetPage<void>(
      name: Routes.editProfile,
      page: () => const EditProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage<void>(
      name: Routes.dataPrivacy,
      page: () => const DataPrivacyView(),
      binding: ProfileBinding(),
    ),
    GetPage<void>(
      name: Routes.accountDeleted,
      page: () => const AccountDeletedView(),
      binding: ProfileBinding(),
    ),
    GetPage<void>(
      name: Routes.deleteAccount,
      page: () => const DeleteAccountView(),
      binding: ProfileBinding(),
    ),
    GetPage<void>(
      name: Routes.helpFaqs,
      page: () => const HelpFaqsView(),
      binding: SupportBinding(),
    ),
    GetPage<void>(
      name: Routes.contactSupport,
      page: () => const ContactSupportView(),
      binding: SupportBinding(),
    ),
    GetPage<void>(
      name: Routes.supportRequestSent,
      page: () => const SupportRequestSentView(),
      binding: SupportBinding(),
    ),
    GetPage<void>(
      name: Routes.termsConditions,
      page: () => LegalDocumentView.terms(),
      binding: SupportBinding(),
    ),
    GetPage<void>(
      name: Routes.privacyPolicy,
      page: () => LegalDocumentView.privacy(),
      binding: SupportBinding(),
    ),
  ];
}

class AiDisclaimerPageBinding extends Bindings {
  @override
  void dependencies() {
    AiChatBinding().dependencies();
  }
}
