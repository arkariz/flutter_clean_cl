/*
import 'package:dio/dio.dart';

import '../base_network_service/base_service.dart';
import '{{fileName}}_service_config.dart';

class {{name}}Manager extends BaseService {
  static {{name}}Manager? _instance;
  final {{name}}ServiceConfig serviceConfig = {{name}}ServiceConfig();

  factory {{name}}Manager() {
    _instance ??= {{name}}Manager._internal();
    return _instance!;
  }

  {{name}}Manager._internal() : super(additionalInterceptor: _buildAdditionalInterceptors());

  static List<Interceptor> _buildAdditionalInterceptors() {
    final interceptors = <Interceptor>[];
    return interceptors;
  }

  @override
  String get baseUrl => serviceConfig.getBaseUrl;
}
*/