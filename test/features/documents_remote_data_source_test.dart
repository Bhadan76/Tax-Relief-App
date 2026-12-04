import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/network/api_client.dart';
import 'package:tax_app/core/services/token_store.dart';
import 'package:tax_app/features/documents/data/datasources/documents_remote_data_source.dart';

void main() {
  late Dio dio;
  late ApiClient apiClient;
  late DocumentsRemoteDataSource dataSource;
  final requests = <RequestOptions>[];

  setUp(() {
    requests.clear();
    dio = Dio();
    apiClient = ApiClient(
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
    dataSource = DocumentsRemoteDataSource(apiClient);
  });

  test('document and form list queries use collection parameters', () async {
    await dataSource.getDocuments();
    await dataSource.getForms(category: 'popular', search: '1040');

    expect(requests[0].method, 'GET');
    expect(requests[0].path, 'documents');
    expect(requests[0].queryParameters, {'page': 1, 'limit': 20});
    expect(requests[1].method, 'GET');
    expect(requests[1].path, 'forms');
    expect(requests[1].queryParameters, {
      'category': 'popular',
      'search': '1040',
    });
  });

  test('upload sends only the selected file and category fields', () async {
    final directory = await Directory.systemTemp.createTemp('tax-doc-test-');
    final file = File('${directory.path}\\sample.pdf');
    await file.writeAsBytes([1, 2, 3]);
    addTearDown(() => directory.delete(recursive: true));

    await dataSource.uploadDocument(path: file.path, category: 'other');

    final request = requests.single;
    expect(request.method, 'POST');
    expect(request.path, 'documents');
    final form = request.data as FormData;
    expect(
      form.fields.map((entry) => '${entry.key}=${entry.value}'),
      contains('category=other'),
    );
    expect(form.files.map((entry) => entry.key), contains('file'));
    expect(form.fields.any((entry) => entry.key == 'name'), isFalse);
  });

  test(
    'rename, replace, URL, delete, and form save use collection routes',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tax-replace-test-',
      );
      final file = File('${directory.path}\\edited.pdf');
      await file.writeAsBytes([1, 2, 3]);
      addTearDown(() => directory.delete(recursive: true));

      await dataSource.updateDocument(
        documentId: 'doc/1',
        name: 'W-2 2025',
        category: 'income',
      );
      await dataSource.replaceDocumentFile(
        documentId: 'doc/1',
        path: file.path,
        asCopy: false,
      );
      await dataSource.getDocumentUrl('doc/1');
      await dataSource.deleteDocument('doc/1');
      await dataSource.saveForm(formId: 'form/1040', category: 'other');

      expect(requests.map((request) => '${request.method} ${request.path}'), [
        'PATCH documents/doc%2F1',
        'PUT documents/doc%2F1/file',
        'GET documents/doc%2F1/url',
        'DELETE documents/doc%2F1',
        'POST forms/form%2F1040/save',
      ]);
      expect(requests.first.data, {'name': 'W-2 2025', 'category': 'income'});
      expect(requests.last.data, {'category': 'other'});
    },
  );
}
