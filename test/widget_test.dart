import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tax_app/features/ai_chat/presentation/bindings/ai_chat_binding.dart';
import 'package:tax_app/features/ai_chat/presentation/controllers/ai_chat_controller.dart';
import 'package:tax_app/features/ai_chat/presentation/pages/ai_chat_conversation_view.dart';
import 'package:tax_app/features/ai_chat/presentation/pages/ai_chat_history_view.dart';
import 'package:tax_app/features/ai_chat/presentation/pages/ai_chat_hub_view.dart';
import 'package:tax_app/features/ai_chat/presentation/pages/ai_chat_new_view.dart';
import 'package:tax_app/features/ai_chat/presentation/pages/ai_disclaimer_view.dart';
import 'package:tax_app/features/ai_chat/presentation/widgets/delete_chat_dialog.dart';
import 'package:tax_app/features/articles/presentation/bindings/articles_binding.dart';
import 'package:tax_app/features/articles/presentation/pages/article_details_view.dart';
import 'package:tax_app/features/articles/presentation/pages/articles_view.dart';
import 'package:tax_app/features/authentication/presentation/bindings/auth_binding.dart';
import 'package:tax_app/features/authentication/presentation/pages/forgot_password_email_view.dart';
import 'package:tax_app/features/authentication/presentation/pages/forgot_password_otp_view.dart';
import 'package:tax_app/features/authentication/presentation/pages/login_view.dart';
import 'package:tax_app/features/authentication/presentation/pages/register_view.dart';
import 'package:tax_app/features/authentication/presentation/pages/reset_password_view.dart';
import 'package:tax_app/features/authentication/presentation/pages/verify_email_view.dart';
import 'package:tax_app/features/documents/presentation/bindings/documents_binding.dart';
import 'package:tax_app/features/documents/presentation/pages/document_categories_view.dart';
import 'package:tax_app/features/documents/presentation/pages/documents_view.dart';
import 'package:tax_app/features/documents/presentation/pages/folder_pdfs_view.dart';
import 'package:tax_app/features/documents/presentation/pages/irs_form_details_view.dart';
import 'package:tax_app/features/documents/presentation/pages/irs_forms_browse_view.dart';
import 'package:tax_app/features/documents/presentation/pages/pdf_editor_view.dart';
import 'package:tax_app/features/documents/presentation/widgets/document_action_sheets.dart';
import 'package:tax_app/features/fax/presentation/bindings/fax_binding.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_add_details_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_details_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_failed_retry_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_history_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_preview_edit_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_select_document_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_sending_view.dart';
import 'package:tax_app/features/fax/presentation/pages/fax_sent_view.dart';
import 'package:tax_app/features/fax/presentation/pages/send_fax_view.dart';
import 'package:tax_app/features/main_shell/presentation/bindings/main_shell_binding.dart';
import 'package:tax_app/features/main_shell/presentation/pages/main_shell_view.dart';
import 'package:tax_app/features/notifications/presentation/bindings/notifications_binding.dart';
import 'package:tax_app/features/notifications/presentation/controllers/notifications_controller.dart';
import 'package:tax_app/features/notifications/presentation/pages/notifications_view.dart';
import 'package:tax_app/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:tax_app/features/onboarding/presentation/pages/splash_view.dart';
import 'package:tax_app/features/onboarding/presentation/pages/welcome_view.dart';
import 'package:tax_app/features/profile/presentation/bindings/profile_binding.dart';
import 'package:tax_app/features/profile/presentation/pages/account_deleted_view.dart';
import 'package:tax_app/features/profile/presentation/pages/data_privacy_view.dart';
import 'package:tax_app/features/profile/presentation/pages/delete_account_view.dart';
import 'package:tax_app/features/profile/presentation/pages/edit_profile_view.dart';
import 'package:tax_app/features/subscription/presentation/bindings/subscription_binding.dart';
import 'package:tax_app/features/subscription/presentation/pages/choose_subscription_view.dart';
import 'package:tax_app/features/subscription/presentation/pages/subscription_details_view.dart';
import 'package:tax_app/features/subscription/presentation/pages/trial_expired_paywall_view.dart';
import 'package:tax_app/features/subscription/presentation/pages/upgrade_plan_view.dart';
import 'package:tax_app/features/support/presentation/bindings/support_binding.dart';
import 'package:tax_app/features/support/presentation/pages/contact_support_view.dart';
import 'package:tax_app/features/support/presentation/pages/help_faqs_view.dart';
import 'package:tax_app/features/support/presentation/pages/legal_document_view.dart';
import 'package:tax_app/features/support/presentation/pages/support_request_sent_view.dart';
import 'package:tax_app/features/tax_services/presentation/bindings/tax_services_binding.dart';
import 'package:tax_app/features/tax_services/presentation/pages/find_irs_offices_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/idme_account_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/irs_contact_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/irs_helplines_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/irs_office_details_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/irs_payment_portal_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/nearby_irs_offices_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/state_agency_details_view.dart';
import 'package:tax_app/features/tax_services/presentation/pages/state_tax_agency_select_view.dart';
import 'package:tax_app/app/routes/app_pages.dart';
import 'package:tax_app/app/routes/app_routes.dart';
import 'package:tax_app/main.dart';

void main() {
  setUp(() {
    Get.reset();
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('SplashView renders brand logo without auto-timer leakage', (
    tester,
  ) async {
    Get.put<OnboardingController>(
      OnboardingController(autoNavigateFromSplash: false),
    );
    await tester.pumpWidget(const GetMaterialApp(home: SplashView()));

    expect(find.byType(SplashView), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('WelcomeView renders headline and Get Started button', (
    tester,
  ) async {
    Get.put<OnboardingController>(
      OnboardingController(autoNavigateFromSplash: false),
    );
    await tester.pumpWidget(
      GetMaterialApp(getPages: AppPages.routes, home: const WelcomeView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('I already have an account'), findsOneWidget);
  });

  testWidgets('LoginView validates empty email and password fields', (
    tester,
  ) async {
    AuthBinding().dependencies();
    await tester.pumpWidget(
      GetMaterialApp(getPages: AppPages.routes, home: const LoginView()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log In'));
    await tester.pump();

    expect(find.text('Email address is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('Register, VerifyEmail, and Forgot/Reset Password views render', (
    tester,
  ) async {
    AuthBinding().dependencies();
    await tester.pumpWidget(
      GetMaterialApp(getPages: AppPages.routes, home: const RegisterView()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('+27'), findsOneWidget);

    await tester.pumpWidget(
      GetMaterialApp(getPages: AppPages.routes, home: const VerifyEmailView()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Check your inbox'), findsOneWidget);
    expect(find.text('Verify Email'), findsOneWidget);

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: AppPages.routes,
        home: const ForgotPasswordEmailView(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Email Sent!'), findsOneWidget);

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: AppPages.routes,
        home: const ForgotPasswordOtpView(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reset your password'), findsOneWidget);

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: AppPages.routes,
        home: const ResetPasswordView(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Save Changes'), findsOneWidget);
  });

  testWidgets(
    'MainShellView switches Home, Tax Services, Documents, and Account tabs',
    (tester) async {
      MainShellBinding().dependencies();
      await tester.pumpWidget(
        const TaxReliefApp(initialRoute: Routes.mainShell),
      );
      await tester.pumpAndSettle();

      expect(find.byType(MainShellView), findsOneWidget);
      expect(find.text('Hey, Shahzaib'), findsOneWidget);

      await tester.tap(find.text('Tax Services'));
      await tester.pumpAndSettle();
      expect(find.text('IRS Services'), findsOneWidget);
      expect(find.text('ID.me Account'), findsOneWidget);

      await tester.tap(find.text('Documents').last);
      await tester.pumpAndSettle();
      expect(find.byType(DocumentsView), findsOneWidget);
      expect(find.text('Send a Fax'), findsOneWidget);

      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();
      expect(find.text('Keira'), findsOneWidget);
      expect(find.text('Help & FAQs'), findsOneWidget);
    },
  );

  testWidgets(
    'NotificationsView filters categories and marks all notifications read',
    (tester) async {
      NotificationsBinding().dependencies();
      await tester.pumpWidget(const GetMaterialApp(home: NotificationsView()));
      await tester.pumpAndSettle();

      final controller = Get.find<NotificationsController>();
      expect(controller.unreadCount, 3);
      expect(find.text('Free trial ends in 2 hours'), findsOneWidget);

      await tester.tap(find.text('Fax'));
      await tester.pumpAndSettle();

      expect(find.text('Fax failed: Form 4868'), findsOneWidget);
      expect(find.text('Free trial ends in 2 hours'), findsNothing);

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();

      expect(controller.unreadCount, 0);
    },
  );

  testWidgets(
    'AI Chat hub, disclaimer, new chat, conversation, and history render',
    (tester) async {
      AiChatBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(getPages: AppPages.routes, home: const AiChatHubView()),
      );
      await tester.pumpAndSettle();
      expect(find.text('Tell Us Your Tax Problem?'), findsOneWidget);
      expect(find.text('Deduction Finder'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const AiDisclaimerView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Before you start'), findsOneWidget);
      expect(find.text('Start Chatting'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(getPages: AppPages.routes, home: const AiChatNewView()),
      );
      await tester.pumpAndSettle();
      expect(find.text('How can I assist you?'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const AiChatConversationView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(r'$85,000'), findsOneWidget);
      expect(find.text(r'$70,400'), findsOneWidget);

      Get.find<AiChatController>().showOutOfCreditsDialog();
      await tester.pumpAndSettle();
      expect(find.text('You’re out of credits'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const AiChatHistoryView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Chat History'), findsOneWidget);
      expect(find.text('Delete older chats'), findsOneWidget);
    },
  );

  testWidgets(
    'Subscription choose, upgrade, details, and trial expired paywall render',
    (tester) async {
      SubscriptionBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const ChooseSubscriptionView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('£0.00'), findsOneWidget);
      expect(find.text('£14.99'), findsOneWidget);

      await tester.tap(find.text('Annual Plan'));
      await tester.pumpAndSettle();
      expect(find.text('£139.99'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const UpgradePlanView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Upgrade Now'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const SubscriptionDetailsView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('My Subscription'), findsOneWidget);
      expect(find.text('Restore Purchases'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const TrialExpiredPaywallView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Your free trial has ended'), findsOneWidget);
      expect(find.text(r'$149.99'), findsOneWidget);
    },
  );

  testWidgets(
    'All Tax Services flows (IRS, Offices, State Agency, ID.me, Payment) render',
    (tester) async {
      TaxServicesBinding().dependencies();
      for (final page in [
        const IrsContactView(),
        const NearbyIrsOfficesView(),
        const FindIrsOfficesView(),
        const IrsOfficeDetailsView(),
        const StateTaxAgencySelectView(),
        const StateAgencyDetailsView(),
        const IdmeAccountView(),
        const IrsPaymentPortalView(),
      ]) {
        await tester.pumpWidget(
          GetMaterialApp(getPages: AppPages.routes, home: page),
        );
        await tester.pumpAndSettle();
      }
      expect(find.text('Official IRS Payment Portal'), findsOneWidget);
    },
  );

  testWidgets(
    'All Documents, IRS Forms, PDF Editor, and complete Fax flows render',
    (tester) async {
      DocumentsBinding().dependencies();
      FaxBinding().dependencies();

      await tester.pumpWidget(
        GetMaterialApp(getPages: AppPages.routes, home: const DocumentsView()),
      );
      await tester.pumpAndSettle();
      expect(find.text('Salary_Certificate.pdf'), findsWidgets);

      await tester.tap(find.text('Empty View'));
      await tester.pumpAndSettle();
      expect(find.text('No recent files'), findsOneWidget);

      for (final page in [
        const DocumentCategoriesView(),
        const FolderPdfsView(),
        const IrsFormsBrowseView(),
        const IrsFormDetailsView(),
        const PdfEditorView(),
        const SendFaxView(),
        const FaxSelectDocumentView(),
        const FaxPreviewEditView(),
        const FaxAddDetailsView(),
        const FaxSendingView(),
        const FaxSentView(),
        const FaxFailedRetryView(),
        const FaxHistoryView(),
        const FaxDetailsView(),
      ]) {
        await tester.pumpWidget(
          GetMaterialApp(getPages: AppPages.routes, home: page),
        );
        await tester.pumpAndSettle();
      }
      expect(find.text('FX-88421-ZQ'), findsOneWidget);
    },
  );

  testWidgets(
    'Articles, Edit Profile, Data & Privacy, Delete Account, and Help FAQs render',
    (tester) async {
      ArticlesBinding().dependencies();
      ProfileBinding().dependencies();
      SupportBinding().dependencies();

      for (final page in [
        const ArticlesView(),
        const ArticleDetailsView(),
        const EditProfileView(),
        const DataPrivacyView(),
        const DeleteAccountView(),
        const HelpFaqsView(),
      ]) {
        await tester.pumpWidget(
          GetMaterialApp(getPages: AppPages.routes, home: page),
        );
        await tester.pumpAndSettle();
      }
      expect(find.text('How long is the free trial?'), findsOneWidget);
      expect(find.text('Still need help?'), findsOneWidget);
    },
  );

  testWidgets(
    'IRS Helplines, Account Deleted, Contact Support, Legal views, and modals render',
    (tester) async {
      TaxServicesBinding().dependencies();
      ProfileBinding().dependencies();
      SupportBinding().dependencies();

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const IrsHelplinesView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('800-829-1040'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const AccountDeletedView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Account deleted'), findsOneWidget);
      expect(find.text('Back to Welcome'), findsOneWidget);

      for (final page in [
        const ContactSupportView(),
        const SupportRequestSentView(),
        LegalDocumentView.terms(),
        LegalDocumentView.privacy(),
      ]) {
        await tester.pumpWidget(
          GetMaterialApp(getPages: AppPages.routes, home: page),
        );
        await tester.pumpAndSettle();
      }
      expect(find.text('Privacy Policy'), findsOneWidget);
      expect(find.text('Contents'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const Scaffold(body: SizedBox.expand()),
        ),
      );
      await tester.pumpAndSettle();

      Get.dialog<void>(
        DeleteChatDialog(
          chatTitle: '2025 Deduction Check',
          onCancel: () => Get.back<void>(),
          onConfirmDelete: () => Get.back<void>(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Delete this chat?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      var uploaded = false;
      Get.bottomSheet<void>(
        UploadDocumentSheet(onUploadSelected: (_) => uploaded = true),
        isScrollControlled: true,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Upload'));
      await tester.pumpAndSettle();
      expect(uploaded, isTrue);

      Get.bottomSheet<void>(
        UploadSuccessSheet(onUploadAnother: () {}),
        isScrollControlled: true,
      );
      await tester.pumpAndSettle();
      expect(find.text('Upload Another'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      var deleted = false;
      Get.bottomSheet<void>(
        DeleteDocumentSheet(onConfirmDelete: () => deleted = true),
        isScrollControlled: true,
      );
      await tester.pumpAndSettle();
      expect(find.text('Delete Documents'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(deleted, isTrue);
    },
  );

  testWidgets('Narrow 360dp phone layout renders MainShell without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    MainShellBinding().dependencies();
    await tester.pumpWidget(const TaxReliefApp(initialRoute: Routes.mainShell));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tax Services'));
    await tester.pumpAndSettle();
    expect(find.text('IRS Services'), findsOneWidget);

    await tester.tap(find.text('Documents').last);
    await tester.pumpAndSettle();
    expect(find.byType(DocumentsView), findsOneWidget);

    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets(
    'Narrow 360dp phone layout renders OTP, AI Chat Hub, and Plans without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AuthBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const ForgotPasswordOtpView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Send Code'), findsOneWidget);

      AiChatBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(getPages: AppPages.routes, home: const AiChatHubView()),
      );
      await tester.pumpAndSettle();
      expect(find.text('Document Summary'), findsOneWidget);

      SubscriptionBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const ChooseSubscriptionView(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Annual Plan'));
      await tester.pumpAndSettle();
      expect(find.text('£139.99'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const TrialExpiredPaywallView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Your free trial has ended'), findsOneWidget);

      FaxBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(getPages: AppPages.routes, home: const FaxDetailsView()),
      );
      await tester.pumpAndSettle();
      expect(find.text('View Document'), findsOneWidget);
      expect(find.text('Share Receipt'), findsOneWidget);

      TaxServicesBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const StateAgencyDetailsView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Visit Website'), findsOneWidget);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const IrsOfficeDetailsView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Contact IRS'), findsOneWidget);

      DocumentsBinding().dependencies();
      await tester.pumpWidget(
        GetMaterialApp(
          getPages: AppPages.routes,
          home: const IrsFormDetailsView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Download PDF'), findsOneWidget);
    },
  );

  testWidgets(
    'Auth offNamed transitions and MainShell logout do not dispose active controllers',
    (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const TaxReliefApp(initialRoute: Routes.welcome));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('I already have an account'));
      await tester.tap(find.text('I already have an account'));
      await tester.pumpAndSettle();
      expect(find.text('Log in to TaxRelief'), findsOneWidget);

      Get.offNamed<void>(Routes.register);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();
      expect(find.text('Create your account'), findsOneWidget);

      Get.offNamed<void>(Routes.login);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();
      expect(find.text('Log in to TaxRelief'), findsOneWidget);

      await tester.tap(find.text('Log In'));
      await tester.pump();
      expect(find.text('Email address is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);

      await tester.ensureVisible(find.text('Forgot password?'));
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      expect(find.text('Email Sent!'), findsOneWidget);

      await tester.tap(find.text('Send Code'));
      await tester.pumpAndSettle();
      expect(find.text('Reset your password'), findsOneWidget);

      await tester.tap(find.text('Send Code'));
      await tester.pumpAndSettle();
      expect(find.text('Save Changes'), findsOneWidget);

      Get.offAllNamed<void>(Routes.mainShell);
      await tester.pumpAndSettle();
      expect(find.text('Hey, Shahzaib'), findsOneWidget);

      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Log Out'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -140));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log Out'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log Out').last);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();
      expect(find.text('Get Started'), findsOneWidget);
    },
  );
}
