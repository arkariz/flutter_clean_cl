/*
import 'dart:io';
import '{{fileName}}_flavor.dart';

class {{name}}ServiceConfig {
  static final {{name}}ServiceConfig _instance = {{name}}ServiceConfig._internal();
  factory {{name}}ServiceConfig() => _instance;
  {{name}}ServiceConfig._internal();

  String get getBaseUrl => {{name}}FlavorValue.baseUrl;
  String get _nameApiKey => {{name}}FlavorValue.apikey;

  String _accessToken = "";
  Map<String, String> get tokenHeader => {
    "apikey": _nameApiKey,
    HttpHeaders.authorizationHeader: "Bearer $_accessToken",
  };

  void updateAccessToken(String token) {
    _accessToken = token;
  }
}
*/