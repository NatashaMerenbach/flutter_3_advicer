import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/advice_model.dart';
import '../exceptions/exceptions.dart';

abstract class AdviceRemoteDataSource {
  Future<AdviceModel> getRandomAdviceFromApi();
}

class AdviceRemoteDatasourceImpl implements AdviceRemoteDataSource {
  AdviceRemoteDatasourceImpl({http.Client? client})
    : client = client ?? http.Client();

  final http.Client client;

  @override
  Future<AdviceModel> getRandomAdviceFromApi() async {
    final response = await client
        .get(
          Uri.https('api.adviceslip.com', '/advice'),
          headers: {'accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw ServerException(response.reasonPhrase ?? 'Server error');
    } else {
      final body = jsonDecode(response.body);
      if (body is! Map<String, dynamic> ||
          body['slip'] is! Map<String, dynamic>) {
        throw const FormatException('Invalid advice response.');
      }
      final slip = body['slip'] as Map<String, dynamic>;
      if (slip['advice'] is! String ||
          (slip['advice'] as String).trim().isEmpty ||
          slip['id'] is! int) {
        throw const FormatException('Invalid advice response.');
      }
      return AdviceModel.fromJson({
        'advice': slip['advice'],
        'advice_id': slip['id'],
      });
    }
  }
}
