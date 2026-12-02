import '../../core/constants/app_assets.dart';
import '../../features/ai_chat/data/models/chat_models.dart';
import '../../features/documents/data/models/document_models.dart';
import '../../features/notifications/data/models/notification_item_model.dart';
import '../../features/subscription/data/models/subscription_models.dart';
import '../../features/support/data/models/support_models.dart';
import '../../features/home/data/models/tax_activity_model.dart';
import '../../features/articles/data/models/tax_article_model.dart';
import '../../features/tax_services/data/models/tax_service_models.dart';
import '../../features/authentication/data/models/user_profile_model.dart';

/// Local fixture provider supplying sample data for UI modules.
class MockDataProvider {
  UserProfileModel getDefaultProfile() {
    return const UserProfileModel(
      id: 'usr_01',
      fullName: 'Keira',
      firstName: 'Shahzaib',
      email: 'keira@example.com',
      phoneCode: '+27',
      phoneNumber: '82 555 1234',
      avatarAsset: AppAssets.userAvatar,
      isTrialActive: true,
      trialTimeRemaining: '23h 45m left',
    );
  }

  List<String> getPromptSuggestions() {
    return const [
      'How can I reduce my income tax?',
      'Tax deduction?',
      'IRS filing deadlines 2026',
    ];
  }

  List<TaxActivityModel> getRecentActivities() {
    return const [
      TaxActivityModel(
        id: 'act_1',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
      ),
      TaxActivityModel(
        id: 'act_2',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
      ),
      TaxActivityModel(
        id: 'act_3',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
      ),
    ];
  }

  List<String> getResourceCategories() {
    return const [
      'All',
      'Tax Basic',
      'Tax Planning',
      'Tax Deductions',
      'Tax Filing',
    ];
  }

  List<TaxArticleModel> getTaxArticles() {
    return const [
      TaxArticleModel(
        id: 'art_1',
        category: 'Tax Basics',
        title: 'Understanding Income Tax',
        tag: 'Tax Deductions',
        readDuration: '7 min read',
        thumbnailAsset: AppAssets.articleThumbCalc,
        heroAsset: AppAssets.articleDetailHero,
        publishedDate: 'Sunday, • 2 days ago',
        bodyIntro:
            'Income tax is a crucial part of everyday financial planning. This guide explains how federal taxable income is determined, who is required to file, and how standard or itemized deductions reduce your annual liability.\n\nReviewing your filing status early in the season ensures you capture eligible credits and avoid unexpected withholdings.',
        bodySectionHeading: 'What is Income Tax?',
        bodySectionContent:
            'Income tax is a direct tax levied on wages, self-employment earnings, investments, and other reportable income. It funds public services and federal programs.\n\nBy comparing your gross income against IRS tax brackets and allowable adjustments, you can estimate your effective tax rate before submitting your return.',
        isSaved: true,
      ),
      TaxArticleModel(
        id: 'art_2',
        category: 'Tax Basics',
        title: 'Top Tax Deductions\nYou Should Know',
        tag: 'Tax Deductions',
        readDuration: '7 min read',
        thumbnailAsset: AppAssets.articleThumbCalc,
        heroAsset: AppAssets.articleDetailHero,
        publishedDate: 'Saturday, • 3 days ago',
        bodyIntro:
            'Understanding allowable deductions can dramatically cut your taxable Adjusted Gross Income (AGI). Keep receipts organized by category so nothing slips past your return.',
        bodySectionHeading: 'Common Above-the-Line Deductions',
        bodySectionContent:
            'Contributions to traditional IRAs, HSA accounts, student loan interest, and qualified educator or self-employed expenses reduce AGI directly even if you claim the standard deduction.',
        isSaved: false,
      ),
      TaxArticleModel(
        id: 'art_3',
        category: 'Tax Planning',
        title: 'Top Tax Deductions\nYou Should Know',
        tag: 'Tax Deductions',
        readDuration: '7 min read',
        thumbnailAsset: AppAssets.articleThumbCalc,
        heroAsset: AppAssets.articleDetailHero,
        publishedDate: 'Thursday, • 5 days ago',
        bodyIntro:
            'Year-end planning lets taxpayers bundle charitable donations, review retirement contribution limits, and offset capital gains cleanly.',
        bodySectionHeading: 'Planning Before Dec 31',
        bodySectionContent:
            'Maxing out employer-sponsored retirement plans or timing medical reimbursements before year-end can keep you in a lower marginal bracket.',
        isSaved: true,
      ),
      TaxArticleModel(
        id: 'art_4',
        category: 'Tax Filing',
        title: 'Quarterly Estimated\nTax Checklist',
        tag: 'Tax Filing',
        readDuration: '5 min read',
        thumbnailAsset: AppAssets.articleThumb1,
        heroAsset: AppAssets.articleDetailHero,
        publishedDate: 'Tuesday, • 1 week ago',
        bodyIntro:
            'Freelancers, contractors, and sole proprietors often need to pay quarterly estimated taxes using Form 1040-ES to prevent underpayment penalties.',
        bodySectionHeading: 'Key IRS Due Dates',
        bodySectionContent:
            'Mark April 15, June 15, September 15, and January 15 on your calendar and retain payment confirmations inside your Documents vault.',
        isSaved: true,
      ),
      TaxArticleModel(
        id: 'art_5',
        category: 'Tax Deductions',
        title: 'Home Office & Mileage\nWrite-Off Rules',
        tag: 'Tax Deductions',
        readDuration: '6 min read',
        thumbnailAsset: AppAssets.articleThumb1,
        heroAsset: AppAssets.articleDetailHero,
        publishedDate: 'Monday, • 2 weeks ago',
        bodyIntro:
            'Self-employed professionals using a dedicated workspace regularly and exclusively for business can elect either the simplified square-foot rate or actual expenses.',
        bodySectionHeading: 'Standard Mileage vs Actual',
        bodySectionContent:
            'Log business miles daily with date, destination, and purpose so you can substantiate every vehicle deduction cleanly during filing.',
        isSaved: true,
      ),
    ];
  }

  List<NotificationItemModel> getNotifications() {
    return const [
      NotificationItemModel(
        id: 'notif_1',
        title: 'Free trial ends in 2 hours',
        message: 'Upgrade to keep unlimited AI answers.',
        timestamp: '2 min',
        category: NotificationCategory.subscription,
        visualType: NotificationVisualType.trialWarning,
        isUnread: true,
      ),
      NotificationItemModel(
        id: 'notif_2',
        title: 'Fax failed: Form 4868',
        message: 'The line was busy. Tap to retry.',
        timestamp: '1 h',
        category: NotificationCategory.fax,
        visualType: NotificationVisualType.faxFailed,
        isUnread: true,
      ),
      NotificationItemModel(
        id: 'notif_3',
        title: 'Fax delivered: W-9 Request',
        message: 'All 6 pages were delivered.',
        timestamp: 'Yesterday',
        category: NotificationCategory.fax,
        visualType: NotificationVisualType.faxDelivered,
        isUnread: false,
      ),
      NotificationItemModel(
        id: 'notif_4',
        title: 'Subscription renews in 3 days',
        message: r'Premium Monthly · $14.99 on Dec 16.',
        timestamp: '2 days',
        category: NotificationCategory.subscription,
        visualType: NotificationVisualType.subscriptionRenewal,
        isUnread: false,
      ),
      NotificationItemModel(
        id: 'notif_5',
        title: 'Payment received',
        message: 'Thanks! Your Premium plan is active.',
        timestamp: 'Nov 16',
        category: NotificationCategory.subscription,
        visualType: NotificationVisualType.paymentReceived,
        isUnread: false,
      ),
      NotificationItemModel(
        id: 'notif_6',
        title: 'App update 1.2',
        message: 'Faster fax sending and a new documents screen.',
        timestamp: 'Nov 11',
        category: NotificationCategory.updates,
        visualType: NotificationVisualType.appUpdate,
        isUnread: false,
      ),
      NotificationItemModel(
        id: 'notif_7',
        title: 'New Tax Guide Available',
        message: 'Check out our updated tax guide for 2026.',
        timestamp: '2h ago',
        category: NotificationCategory.updates,
        visualType: NotificationVisualType.taxGuide,
        isUnread: true,
      ),
    ];
  }

  List<ChatFeatureCardModel> getChatFeatureCards() {
    return const [
      ChatFeatureCardModel(
        title: 'Deduction Finder',
        subtitle: 'Write-offs, credits &\ndeductions',
        iconAsset: AppAssets.featurePen,
        presetPrompt: 'Find common tax deductions I may qualify for this year.',
      ),
      ChatFeatureCardModel(
        title: 'Document Summary',
        subtitle: 'W-2, 1099, receipts & forms',
        iconAsset: AppAssets.featureReceipt,
        presetPrompt: 'Help me summarize what I need from my W-2 and 1099s.',
      ),
      ChatFeatureCardModel(
        title: 'Tax Strategy',
        subtitle: 'Year-end planning & savings',
        iconAsset: AppAssets.featureStrategy,
        presetPrompt:
            'What year-end tax planning steps can lower my liability?',
      ),
      ChatFeatureCardModel(
        title: 'Filing Assistant',
        subtitle: 'Step-by-step bracket guide',
        iconAsset: AppAssets.featureCalculator,
        presetPrompt:
            'Walk me through calculating my taxable bracket step by step.',
      ),
    ];
  }

  List<ChatSessionModel> getChatSessions() {
    return const [
      ChatSessionModel(
        id: 'sess_1',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'Today',
      ),
      ChatSessionModel(
        id: 'sess_2',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'Today',
      ),
      ChatSessionModel(
        id: 'sess_3',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'Today',
      ),
      ChatSessionModel(
        id: 'sess_4',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Week',
      ),
      ChatSessionModel(
        id: 'sess_5',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Week',
      ),
      ChatSessionModel(
        id: 'sess_6',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Week',
      ),
      ChatSessionModel(
        id: 'sess_7',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Month',
      ),
      ChatSessionModel(
        id: 'sess_8',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Month',
      ),
      ChatSessionModel(
        id: 'sess_9',
        title: 'Income Tax Calculation',
        preview: "Here's how to calculate your income tax..",
        relativeTime: '26 minutes',
        periodBucket: 'This Month',
      ),
    ];
  }

  List<ChatMessageModel> getInitialChatMessages() {
    return const [
      ChatMessageModel(
        id: 'msg_1',
        isUser: true,
        text:
            'Can you explain how standard deductions and write-offs lower my taxable income?',
        timestamp: '9:41 AM',
      ),
      ChatMessageModel(
        id: 'msg_2',
        isUser: false,
        text:
            r'Tax deductions directly reduce your Adjusted Gross Income (AGI). If you make $85,000 and claim the $14,600 standard deduction, your taxable base drops to $70,400, saving you thousands in higher tax brackets.',
        highlightedTerm: 'Adjusted Gross Income (AGI)',
        highlightedAmount: r'$70,400',
        timestamp: '9:41 AM',
        bracketSnapshot: TaxBracketSnapshot(
          headerLabel: '2024 TAX BRACKET\nFLOW',
          grossIncome: r'$85,000',
          taxableIncome: r'$70,400',
          deductionApplied: r'-$14,600',
        ),
      ),
      ChatMessageModel(
        id: 'msg_3',
        isUser: true,
        text: 'Give me a real-world example for mileage write-offs.',
        timestamp: '9:41 AM',
      ),
    ];
  }

  List<SubscriptionPlanModel> getSubscriptionPlans() {
    return const [
      SubscriptionPlanModel(
        id: 'free_tier',
        name: 'Free Starter',
        monthlyPrice: '£0.00',
        annualPrice: '£0.00',
        badgeLabel: 'Monthly',
        annualBadgeLabel: 'Annual',
        features: ['250 AI Chat', 'Access to Free Resources'],
        isPremium: false,
      ),
      SubscriptionPlanModel(
        id: 'premium_tier',
        name: 'Premium',
        monthlyPrice: '£14.99',
        annualPrice: '£139.99',
        badgeLabel: 'Monthly',
        annualBadgeLabel: 'Save 22%',
        features: [
          'Unlimited AI Chat',
          'Access to Premium Resources',
          'Priority Support',
        ],
        isPremium: true,
      ),
    ];
  }

  SubscriptionDetailsModel getActiveSubscriptionDetails() {
    return const SubscriptionDetailsModel(
      planName: 'Premium Monthly',
      statusLabel: 'Active',
      price: r'$14.99',
      periodLabel: '/month',
      renewalNote: 'Renews automatically on Dec 16, 2026',
      startedAt: 'Nov 16, 2026',
      nextBillingAt: 'Dec 16, 2026',
      autoRenew: true,
      billedThrough: 'App Store',
    );
  }

  List<IrsOfficeModel> getIrsOffices() {
    return const [
      IrsOfficeModel(
        id: 'irs_1',
        name: 'IRS Taxpayer Assistance\nCenter',
        address: '1111 Constitution Ave NW,\nWashington, DC 20224',
        distanceLabel: '2.5 mi',
        imageAsset: AppAssets.irsOfficeTac,
        hours: 'Mon - Fri · 8:30 AM - 4:30 PM',
        phone: '1-844-545-5640',
      ),
      IrsOfficeModel(
        id: 'irs_2',
        name: 'IRS Local Office',
        address: '1200 Pennsylvania Ave NW,\nWashington, DC 20004',
        distanceLabel: '3.8 mi',
        imageAsset: AppAssets.irsOfficeLocal,
        hours: 'Mon - Fri · 8:30 AM - 4:30 PM',
        phone: '1-800-829-1040',
      ),
      IrsOfficeModel(
        id: 'irs_3',
        name: 'IRS Capitol Assistance Desk',
        address: '500 N Capitol St NW,\nWashington, DC 20001',
        distanceLabel: '4.9 mi',
        imageAsset: AppAssets.irsOfficeTac,
        hours: 'Mon - Fri · 9:00 AM - 4:00 PM',
        phone: '1-800-829-1040',
      ),
    ];
  }

  List<StateAgencyModel> getStateAgencies() {
    return const [
      StateAgencyModel(
        code: 'CA',
        name: 'California',
        agencyName: 'Franchise Tax Board',
        phone: '(800) 852-5711',
        website: 'ftb.ca.gov',
        address: 'PO Box 942840, Sacramento, CA 94240',
        hours: 'Mon–Fri, 8 AM – 5 PM PT',
        isQuickMatch: true,
      ),
      StateAgencyModel(
        code: 'NC',
        name: 'North Carolina',
        agencyName: 'North Carolina Department of Revenue',
        phone: '1-877-252-3052',
        website: 'www.ncdor.gov',
        isQuickMatch: true,
      ),
      StateAgencyModel(
        code: 'SC',
        name: 'South Carolina',
        agencyName: 'South Carolina Department of Revenue',
        phone: '1-844-898-8542',
        website: 'dor.sc.gov',
        isQuickMatch: true,
      ),
      StateAgencyModel(
        code: 'AL',
        name: 'Alabama',
        agencyName: 'Alabama Department of Revenue',
        phone: '1-334-242-1170',
        website: 'www.revenue.alabama.gov',
      ),
      StateAgencyModel(
        code: 'AK',
        name: 'Alaska',
        agencyName: 'Alaska Department of Revenue (Tax Division)',
        phone: '1-907-269-6620',
        website: 'tax.alaska.gov',
      ),
      StateAgencyModel(
        code: 'AZ',
        name: 'Arizona',
        agencyName: 'Arizona Department of Revenue',
        phone: '1-602-255-3381',
        website: 'azdor.gov',
      ),
      StateAgencyModel(
        code: 'AR',
        name: 'Arkansas',
        agencyName: 'Arkansas Dept. of Finance and Administration',
        phone: '1-501-682-1100',
        website: 'www.dfa.arkansas.gov',
      ),
      StateAgencyModel(
        code: 'CO',
        name: 'Colorado',
        agencyName: 'Colorado Department of Revenue',
        phone: '1-303-238-7378',
        website: 'tax.colorado.gov',
      ),
      StateAgencyModel(
        code: 'FL',
        name: 'Florida',
        agencyName: 'Florida Department of Revenue',
        phone: '1-850-488-6800',
        website: 'floridarevenue.com',
      ),
      StateAgencyModel(
        code: 'NY',
        name: 'New York',
        agencyName: 'NY State Dept. of Taxation and Finance',
        phone: '1-518-457-5181',
        website: 'www.tax.ny.gov',
      ),
    ];
  }

  List<DocumentFileModel> getRecentDocuments() {
    return const [
      DocumentFileModel(
        id: 'doc_1',
        name: 'Salary_Certificate.pdf',
        timestamp: '12:01 AM • May 10, 2024',
        category: 'Income Documents',
      ),
      DocumentFileModel(
        id: 'doc_2',
        name: 'Salary_Certificate.pdf',
        timestamp: '12:01 AM • May 10, 2024',
        category: 'Income Documents',
      ),
      DocumentFileModel(
        id: 'doc_3',
        name: 'Salary_Certificate.pdf',
        timestamp: '12:01 AM • May 10, 2024',
        category: 'Tax Returns',
      ),
      DocumentFileModel(
        id: 'form_1',
        name: 'Form_1040_Individual.pdf',
        timestamp: 'IRS Official • 2025 Tax Year',
        category: 'IRS Forms',
        isIrsForm: true,
      ),
      DocumentFileModel(
        id: 'form_2',
        name: 'Form_W9_Request.pdf',
        timestamp: 'IRS Official • Rev. March 2024',
        category: 'IRS Forms',
        isIrsForm: true,
      ),
      DocumentFileModel(
        id: 'form_3',
        name: 'Form_4868_Extension.pdf',
        timestamp: 'IRS Official • 6-Month Extension',
        category: 'IRS Forms',
        isIrsForm: true,
      ),
    ];
  }

  List<DocumentCategoryModel> getDocumentCategories() {
    return const [
      DocumentCategoryModel(
        id: 'cat_income',
        title: 'Income Documents',
        subtitle: 'Salary slips, income statements',
        fileCountLabel: '08',
      ),
      DocumentCategoryModel(
        id: 'cat_returns',
        title: 'Tax Returns',
        subtitle: 'Previous tax returns and filings',
        fileCountLabel: '08',
      ),
      DocumentCategoryModel(
        id: 'cat_receipts',
        title: 'Receipts',
        subtitle: 'Payments and purchase receipts',
        fileCountLabel: '08',
      ),
      DocumentCategoryModel(
        id: 'cat_business',
        title: 'Business Expenses',
        subtitle: 'Invoices and business costs',
        fileCountLabel: '08',
      ),
      DocumentCategoryModel(
        id: 'cat_other',
        title: 'Other Documents',
        subtitle: 'Other tax-related files',
        fileCountLabel: '08',
      ),
    ];
  }

  List<FaxStepItemModel> getFaxSteps() {
    return const [
      FaxStepItemModel(
        id: 'fax_step_1',
        title: 'Select a Document',
        subtitle: 'Choose an IRS form or PDF file',
        iconAsset: AppAssets.faxDocIcon,
      ),
      FaxStepItemModel(
        id: 'fax_step_2',
        title: 'Preview Document',
        subtitle: 'Review your document',
        iconAsset: AppAssets.faxEyePreview,
      ),
      FaxStepItemModel(
        id: 'fax_step_3',
        title: 'Enter Recipient Details',
        subtitle: 'Add recipient name and fax number',
        iconAsset: AppAssets.faxUserInfo,
      ),
      FaxStepItemModel(
        id: 'fax_step_4',
        title: 'Send Fax',
        subtitle: 'Track status and get confirmation',
        iconAsset: AppAssets.faxSendAirplane,
      ),
    ];
  }

  List<String> getFaqCategories() {
    return const ['All', 'Subscription', 'IRS', 'Fax'];
  }

  List<FaqItemModel> getFaqItems() {
    return const [
      FaqItemModel(
        id: 'faq_1',
        category: 'IRS',
        question: 'Is TaxRelief gpt. a replacement for a tax professional?',
        answer:
            'No. TaxRelief gpt. provides helpful general tax education and workflow tools, while complex filings should be verified by a licensed CPA or enrolled agent.',
      ),
      FaqItemModel(
        id: 'faq_2',
        category: 'Subscription',
        question: 'How long is the free trial?',
        answer:
            'New accounts get one 24-hour free trial with premium features. After it ends you can subscribe monthly or yearly.',
      ),
      FaqItemModel(
        id: 'faq_3',
        category: 'Subscription',
        question: 'How do I cancel my subscription?',
        answer:
            'Open Account > Subscription > Cancel Subscription to manage or turn off auto-renewal anytime through your App Store settings.',
      ),
      FaqItemModel(
        id: 'faq_4',
        category: 'IRS',
        question: 'Can I pay the IRS inside the app?',
        answer:
            'Tax Services links you directly to official IRS Direct Pay and EFTPS government portals so payments remain encrypted end-to-end with the IRS.',
      ),
      FaqItemModel(
        id: 'faq_5',
        category: 'Fax',
        question: 'How do I know my fax was delivered?',
        answer:
            'You will receive a push notification and an entry in Fax History once all pages have been transmitted with delivery confirmation.',
      ),
    ];
  }

  List<IrsFormModel> getIrsForms() {
    return const [
      IrsFormModel(
        id: 'irs_1040',
        shortBadge: '1040',
        formTitle: 'Form 1040',
        subtitle: 'U.S. Individual Income Tax Return',
        category: 'Individual',
        pagesCount: 2,
        revision: '2026',
        sizeLabel: '212 KB',
        description:
            'Use Form 1040 to file your annual federal income tax return. Includes income, deductions, credits and refund or amount owed.',
        isDownloaded: true,
      ),
      IrsFormModel(
        id: 'irs_w4',
        shortBadge: 'W-4',
        formTitle: 'Form W-4',
        subtitle: "Employee's Withholding Certificate",
        category: 'Individual',
        pagesCount: 4,
        revision: '2026',
        sizeLabel: '184 KB',
        description:
            'Complete Form W-4 so your employer can withhold the correct federal income tax from your pay.',
      ),
      IrsFormModel(
        id: 'irs_w9',
        shortBadge: 'W-9',
        formTitle: 'Form W-9',
        subtitle: 'Request for Taxpayer ID Number',
        category: 'Business',
        pagesCount: 6,
        revision: '2026',
        sizeLabel: '240 KB',
        description:
            'Provide your correct Taxpayer Identification Number (TIN) to entities reporting income paid to you.',
      ),
      IrsFormModel(
        id: 'irs_4868',
        shortBadge: '4868',
        formTitle: 'Form 4868',
        subtitle: 'Extension of Time to File',
        category: 'Individual',
        pagesCount: 4,
        revision: '2026',
        sizeLabel: '160 KB',
        description:
            'Application for automatic extension of time to file your U.S. individual federal income tax return.',
      ),
      IrsFormModel(
        id: 'irs_9465',
        shortBadge: '9465',
        formTitle: 'Form 9465',
        subtitle: 'Installment Agreement Request',
        category: 'Payments',
        pagesCount: 3,
        revision: '2026',
        sizeLabel: '148 KB',
        description:
            'Use Form 9465 to request a monthly installment plan if you cannot pay the full amount you owe.',
      ),
      IrsFormModel(
        id: 'irs_1099_nec',
        shortBadge: '1099-NEC',
        formTitle: 'Form 1099-NEC',
        subtitle: 'Nonemployee Compensation',
        category: 'Business',
        pagesCount: 6,
        revision: '2026',
        sizeLabel: '295 KB',
        description:
            'Report payments of \$600 or more made in the course of trade or business for contractor services.',
      ),
    ];
  }

  List<FaxHistoryItemModel> getFaxHistory() {
    return const [
      FaxHistoryItemModel(
        id: 'fax_1',
        documentTitle: 'Form 4868',
        recipientLabel: 'To IRS · Austin Center',
        recipientShort: 'IRS – Austin Center',
        faxNumber: '+1 (855) 215-1627',
        timestamp: 'Today · 9:14 AM',
        pagesCount: 4,
        confirmationId: 'FX-4868-RETRY',
        status: FaxTransmissionStatus.failed,
      ),
      FaxHistoryItemModel(
        id: 'fax_2',
        documentTitle: 'Form 1040',
        recipientLabel: 'To IRS · Kansas City',
        recipientShort: 'IRS Processing Center',
        faxNumber: '1-855-123-4567',
        timestamp: 'Today · 8:02 AM',
        pagesCount: 8,
        confirmationId: 'FX-1040-SYNC',
        status: FaxTransmissionStatus.sending,
      ),
      FaxHistoryItemModel(
        id: 'fax_3',
        documentTitle: 'W-9 Request',
        recipientLabel: 'To Brightside Accounting',
        recipientShort: 'Brightside Accounting',
        faxNumber: '+1 (415) 555-0199',
        timestamp: 'Yesterday · 4:40 PM',
        pagesCount: 6,
        confirmationId: 'FX-88421-ZQ',
        status: FaxTransmissionStatus.delivered,
      ),
      FaxHistoryItemModel(
        id: 'fax_4',
        documentTitle: 'Form 9465',
        recipientLabel: 'To IRS · Fresno',
        recipientShort: 'IRS – Fresno Center',
        faxNumber: '+1 (855) 890-4410',
        timestamp: 'Nov 18 · 11:05 AM',
        pagesCount: 3,
        confirmationId: 'FX-77102-AB',
        status: FaxTransmissionStatus.delivered,
      ),
      FaxHistoryItemModel(
        id: 'fax_5',
        documentTitle: 'Medical receipts.pdf',
        recipientLabel: 'To Dr. Patel Clinic',
        recipientShort: 'Dr. Patel Clinic',
        faxNumber: '+1 (312) 555-0148',
        timestamp: 'Nov 12 · 2:30 PM',
        pagesCount: 5,
        confirmationId: 'FX-66019-KL',
        status: FaxTransmissionStatus.delivered,
      ),
    ];
  }
}
