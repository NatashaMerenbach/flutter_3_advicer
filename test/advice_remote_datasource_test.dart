import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_3_advicer/0_data/datasources/advice_remote_datasource.dart';

void main() {
  test('parses the advice API response', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'api.adviceslip.com');
      return http.Response(
        '{"slip":{"id":100,"advice":"Keep learning."}}',
        200,
      );
    });
    addTearDown(client.close);
    final source = AdviceRemoteDatasourceImpl(client: client);
    final advice = await source.getRandomAdviceFromApi();
    expect(advice.advice, 'Keep learning.');
    expect(advice.id, 100);
  });

  test('rejects unsuccessful and malformed responses', () async {
    for (final response in [
      http.Response('Unavailable', 503),
      http.Response('{}', 200),
    ]) {
      final client = MockClient((_) async => response);
      addTearDown(client.close);
      final source = AdviceRemoteDatasourceImpl(client: client);
      await expectLater(source.getRandomAdviceFromApi(), throwsException);
    }
  });
}
