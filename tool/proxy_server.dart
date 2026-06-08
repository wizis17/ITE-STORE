import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

const String demoProductsUrl =
    'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/demo/products.json';
const int defaultPort = 8081;

Future<void> main(List<String> args) async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? defaultPort;
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);

  stdout.writeln('CORS proxy running at http://localhost:$port');
  await for (final request in server) {
    if (request.method == 'OPTIONS') {
      _writeCorsHeaders(request.response);
      request.response.statusCode = HttpStatus.noContent;
      await request.response.close();
      continue;
    }

    if (request.method != 'GET') {
      request.response.statusCode = HttpStatus.methodNotAllowed;
      await request.response.close();
      continue;
    }

    if (request.uri.path == '/api/products') {
      await _handleProducts(request);
      continue;
    }

    if (request.uri.path == '/api/image') {
      await _handleImage(request);
      continue;
    }

    request.response.statusCode = HttpStatus.notFound;
    await request.response.close();
    continue;
  }
}

Future<void> _handleProducts(HttpRequest request) async {
  try {
    final envUrl = request.uri.queryParameters['envUrl'];
    final targetUrl = (envUrl != null && envUrl.isNotEmpty) ? envUrl : demoProductsUrl;
    final upstream = await http.get(Uri.parse(targetUrl));
    _writeCorsHeaders(request.response);
    request.response.statusCode = upstream.statusCode;
    request.response.headers.contentType =
        ContentType('application', 'json', charset: 'utf-8');
    request.response.write(upstream.body);
    await request.response.close();
  } on Exception catch (error) {
    _writeCorsHeaders(request.response);
    request.response.statusCode = HttpStatus.internalServerError;
    request.response.write(jsonEncode({'error': error.toString()}));
    await request.response.close();
  }
}

Future<void> _handleImage(HttpRequest request) async {
  final imageUrl = request.uri.queryParameters['url'];
  if (imageUrl == null || imageUrl.isEmpty) {
    request.response.statusCode = HttpStatus.badRequest;
    await request.response.close();
    return;
  }

  final targetUri = Uri.tryParse(imageUrl);
  if (targetUri == null || !targetUri.hasScheme) {
    request.response.statusCode = HttpStatus.badRequest;
    await request.response.close();
    return;
  }

  try {
    final upstream = await http.get(targetUri);
    _writeCorsHeaders(request.response);
    request.response.statusCode = upstream.statusCode;
    final contentType = upstream.headers[HttpHeaders.contentTypeHeader];
    if (contentType != null) {
      request.response.headers.set(HttpHeaders.contentTypeHeader, contentType);
    }
    request.response.add(upstream.bodyBytes);
    await request.response.close();
  } on Exception catch (error) {
    _writeCorsHeaders(request.response);
    request.response.statusCode = HttpStatus.internalServerError;
    request.response.write(jsonEncode({'error': error.toString()}));
    await request.response.close();
  }
}

void _writeCorsHeaders(HttpResponse response) {
  response.headers.set('Access-Control-Allow-Origin', '*');
  response.headers.set('Access-Control-Allow-Methods', 'GET, OPTIONS');
  response.headers.set('Access-Control-Allow-Headers', 'Content-Type');
}
