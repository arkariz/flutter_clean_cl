import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../data/services/network_service/example_service/example_flavor.dart';
import 'develop/example_environtment_develop.dart';
import 'production/example_environtment_production.dart';
import 'quality/example_environtment_quality.dart';
import 'staging/example_environtment_staging.dart';

class Flavor {
  static Future<void> initialize(String env) async {
    switch (env.toLowerCase()) {
      case "dev":
        await dotenv.load(fileName: "lib/presentation/flavor/env/develop.env");
        // set develop
        setExampleFlavor(ExampleEnvirontmentDevelop());
        break;
      case "quality":
        await dotenv.load(fileName: "lib/presentation/flavor/env/quality.env");
        // set quality
        setExampleFlavor(ExampleEnvirontmentQuality());
        break;
      case "staging":
        await dotenv.load(fileName: "lib/presentation/flavor/env/staging.env");
        // set staging
        setExampleFlavor(ExampleEnvirontmentStaging());
        break;
      case "production":
        await dotenv.load(fileName: "lib/presentation/flavor/env/production.env");
        // set production
        setExampleFlavor(ExampleEnvirontmentProduction());
        break;
      default:
        await dotenv.load(fileName: "lib/presentation/flavor/env/production.env");
        setExampleFlavor(ExampleEnvirontmentProduction());
        break;
    }
  }
}