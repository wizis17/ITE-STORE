import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/services/environment_service.dart';
import 'package:my_app/services/product_api.dart';

void main() {
  group('EnvironmentService Tests', () {
    setUp(() {
      // Reset to default
      EnvironmentService.setEnvironment(AppEnvironment.demo);
    });

    test('Default environment should be Demo', () {
      expect(EnvironmentService.currentEnvironment.value, AppEnvironment.demo);
      expect(
        EnvironmentService.baseUrl,
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/demo/',
      );
    });

    test('Environment change updates baseUrl correctly', () {
      EnvironmentService.setEnvironment(AppEnvironment.dev);
      expect(EnvironmentService.currentEnvironment.value, AppEnvironment.dev);
      expect(
        EnvironmentService.baseUrl,
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/',
      );

      EnvironmentService.setEnvironment(AppEnvironment.uat);
      expect(EnvironmentService.currentEnvironment.value, AppEnvironment.uat);
      expect(
        EnvironmentService.baseUrl,
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/uat/',
      );

      EnvironmentService.setEnvironment(AppEnvironment.prod);
      expect(EnvironmentService.currentEnvironment.value, AppEnvironment.prod);
      expect(
        EnvironmentService.baseUrl,
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/prod/',
      );
    });

    test('ProductApi.productsUri uses EnvironmentService.baseUrl by default', () {
      EnvironmentService.setEnvironment(AppEnvironment.uat);
      final productsUri = ProductApi.productsUri();
      expect(
        productsUri.toString(),
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/uat/products.json',
      );
    });

    test('ProductApi.productsUri supports custom baseUrl overrides', () {
      EnvironmentService.setEnvironment(AppEnvironment.uat);
      final productsUri = ProductApi.productsUri(
        baseUrl: 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/',
      );
      expect(
        productsUri.toString(),
        'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/products.json',
      );
    });
  });
}
