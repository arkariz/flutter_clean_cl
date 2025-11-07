import '../../../data/services/network_service/example_service/example_flavor.dart';
import '../../core/config/dot_env_config.dart';

class ExampleEnvirontmentDevelop extends ExampleFlavor { 
  @override
  String get apikey => DotEnvConfig.exampleApikey;

  @override
  String get baseUrl => "https://example.com";

  @override
  String get environtment => "dev";

}