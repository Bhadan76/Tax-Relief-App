import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/network/api_client.dart';
import 'package:tax_app/core/services/token_store.dart';
import 'package:tax_app/features/articles/data/datasources/articles_remote_data_source.dart';
import 'package:tax_app/features/fax/data/datasources/fax_remote_data_source.dart';
import 'package:tax_app/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:tax_app/features/support/data/datasources/support_remote_data_source.dart';
import 'package:tax_app/features/tax_services/data/datasources/tax_services_remote_data_source.dart';

void main() {
  late Dio dio;
  final requests = <RequestOptions>[];
  late TaxServicesRemoteDataSource taxSource;
  late FaxRemoteDataSource faxSource;
  late ArticlesRemoteDataSource articlesSource;
  late NotificationsRemoteDataSource notificationsSource;
  late SupportRemoteDataSource supportSource;

  setUp(() {
    requests.clear();
    dio = Dio();
    final apiClient = ApiClient(
      dio: dio,
      baseUrl: 'https://example.test/api/v1',
      tokenStore: MemoryTokenStore(),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          requests.add(options);
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              data: {
                'success': true,
                'message': 'Success',
                'data': <String, dynamic>{},
                'meta': <String, dynamic>{},
              },
            ),
          );
        },
      ),
    );
    taxSource = TaxServicesRemoteDataSource(apiClient);
    faxSource = FaxRemoteDataSource(apiClient);
    articlesSource = ArticlesRemoteDataSource(apiClient);
    notificationsSource = NotificationsRemoteDataSource(apiClient);
    supportSource = SupportRemoteDataSource(apiClient);
  });

  test(
    'tax service calls use the collection paths and location parameters',
    () async {
      await taxSource.getIrsInfo();
      await taxSource.getStates();
      await taxSource.getState('CA');
      await taxSource.getOffices(latitude: 34.05, longitude: -118.24);
      await taxSource.getOffice('office-1');

      expect(requests.map((request) => '${request.method} ${request.path}'), [
        'GET tax/irs',
        'GET tax/states',
        'GET tax/states/CA',
        'GET tax/offices',
        'GET tax/offices/office-1',
      ]);
      expect(requests[3].queryParameters, {'lat': 34.05, 'lng': -118.24});
    },
  );

  test('fax requests use collection fields and pagination', () async {
    await faxSource.sendFax(
      documentId: 'document-1',
      recipientName: 'IRS Office',
      faxNumber: '+12025550143',
      note: 'Please confirm receipt',
    );
    await faxSource.getFaxes();
    await faxSource.getFax('fax-1');
    await faxSource.retryFax(faxId: 'fax-1', faxNumber: '+12025550143');

    expect(requests.map((request) => '${request.method} ${request.path}'), [
      'POST faxes',
      'GET faxes',
      'GET faxes/fax-1',
      'POST faxes/fax-1/retry',
    ]);
    expect(requests[0].data, {
      'documentId': 'document-1',
      'recipientName': 'IRS Office',
      'faxNumber': '+12025550143',
      'note': 'Please confirm receipt',
    });
    expect(requests[1].queryParameters, {
      'status': 'all',
      'page': 1,
      'limit': 20,
    });
    expect(requests[3].data, {'faxNumber': '+12025550143'});
  });

  test(
    'article and notification calls use the specified HTTP methods',
    () async {
      await articlesSource.getCategories();
      await articlesSource.getArticles();
      await articlesSource.getArticle('article-1');
      await articlesSource.toggleSaved('article-1');
      await notificationsSource.getNotifications();
      await notificationsSource.markRead('notification-1');
      await notificationsSource.markAllRead();

      expect(requests.map((request) => '${request.method} ${request.path}'), [
        'GET articles/categories',
        'GET articles',
        'GET articles/article-1',
        'POST articles/article-1/save',
        'GET notifications',
        'PATCH notifications/notification-1/read',
        'POST notifications/read-all',
      ]);
      expect(requests[1].queryParameters, {'page': 1, 'limit': 20});
      expect(requests[4].queryParameters, {
        'type': 'all',
        'page': 1,
        'limit': 20,
      });
    },
  );

  test('help and content calls use exact user-facing routes', () async {
    await supportSource.getFaqCategories();
    await supportSource.getFaqs();
    await supportSource.getTopics();
    await supportSource.createTicket(
      topic: 'billing',
      email: 'alex@example.com',
      message: 'I was charged twice this month.',
    );
    await supportSource.getTerms();
    await supportSource.getPrivacy();
    await supportSource.getAiDisclaimer();

    expect(requests.map((request) => '${request.method} ${request.path}'), [
      'GET faqs/categories',
      'GET faqs',
      'GET support/topics',
      'POST support/tickets',
      'GET content/terms',
      'GET content/privacy',
      'GET content/ai-disclaimer',
    ]);
    final form = requests[3].data as FormData;
    expect(form.fields.map((entry) => '${entry.key}=${entry.value}').toSet(), {
      'topic=billing',
      'email=alex@example.com',
      'message=I was charged twice this month.',
    });
  });
}
