import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/celestial_body.dart';

class AstrophysicsApiException implements Exception {
  final String message;
  AstrophysicsApiException(this.message);

  @override
  String toString() => message;
}

class AstrophysicsService {
  final http.Client _client;
  static const String _endpoint =
      'https://images-api.nasa.gov/search?q=nebula%20galaxy&media_type=image&page_size=20';

  AstrophysicsService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<CelestialBody>> fetchCelestialBodies() async {
    try {
      final response = await _client
          .get(Uri.parse(_endpoint))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw AstrophysicsApiException(
          'Falha ao consultar o catálogo celeste (HTTP ${response.statusCode}).',
        );
      }

      final dynamic decoded = jsonDecode(response.body);
      final collection = decoded is Map<String, dynamic>
          ? decoded['collection'] as Map<String, dynamic>?
          : null;
      final items = collection?['items'];

      if (items is! List) {
        throw AstrophysicsApiException('Formato JSON inesperado da API.');
      }

      return items
          .where((item) => item is Map<String, dynamic>)
          .map((item) => CelestialBody.fromJson(item as Map<String, dynamic>))
          .where((body) => body.imageUrl.isNotEmpty)
          .toList();
    } on http.ClientException {
      throw AstrophysicsApiException(
        'Sem conexão com a internet ou falha na requisição de rede.',
      );
    } on SocketException {
      throw AstrophysicsApiException(
        'Sem conexão com a internet. Verifique sua rede e tente novamente.',
      );
    } on TimeoutException {
      throw AstrophysicsApiException(
        'O servidor da NASA demorou muito para responder (tempo esgotado).',
      );
    } on FormatException {
      throw AstrophysicsApiException(
        'Erro ao decodificar os dados JSON recebidos.',
      );
    } catch (e) {
      if (e is AstrophysicsApiException) rethrow;
      throw AstrophysicsApiException('Erro inesperado: $e');
    }
  }
}