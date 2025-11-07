import 'dart:io';

import 'package:flutter_clean_cli/templates/create_project/data/services/network_service/base_network_service/utils/extensions.dart';
import 'package:flutter_clean_cli/utils/console_output.dart';
import 'package:flutter_clean_cli/utils/string_extention.dart';
import 'package:flutter_clean_cli/version.dart';

class CreateNetworkManager {
  Future<void> execute() async {
    final fileName = ConsoleOutput.inputPrompt('Enter your network manager name (example: firebase_firestore): ');
    await _generateTemplate(fileName);
    await _addFlavor(fileName);
  }


  /// Generates template files from the predefined template directory.
  Future<void> _generateTemplate(String fileName) async {
    final templateDir = _getTemplateDirectory();
    for (final file in templateDir.listSync(recursive: true)) {
      if (file is File) {
        String relativePath = file.path.replaceFirst(templateDir.path, '');
        relativePath = relativePath.replaceAll('example', fileName);
        final outputPath = 'lib/$relativePath';
        final outputFile = File(outputPath);

        outputFile.createSync(recursive: true);
        String updatedContent = await file.readAsString();
        updatedContent = updatedContent.replaceAll('{{name}}', fileName.toCamelCase());
        updatedContent = updatedContent.replaceAll('{{fileName}}', fileName);
        updatedContent = updatedContent.replaceFirst('/*', '').replaceFirst('*/', '');
        await outputFile.writeAsString(updatedContent);
      }
    }

    ConsoleOutput.log(successOutput: 'Template generated successfully');
  }

  Future<void> _addFlavor(String fileName) async {
    final flavor = ['develop', 'quality', 'staging', 'production'];
    final diFile = _getFlavorFile();
    String content = await diFile.readAsString();
    for (var env in flavor) {
      content = content.replaceFirst(
        RegExp('// set $env'),
        '''// set $env
        set${fileName.toCamelCase()}Flavor(${fileName.toCamelCase()}Environtment${env.capitalizeFirst}());'''
      );
      content = content.replaceFirst(
        RegExp(r';'),
        ";\nimport '$env/${fileName}_environtment_$env.dart';",
      ); 
    }
    content = content.replaceFirst(
      RegExp(r';'),
      ";\nimport '../../data/services/network_service/${fileName}_service/${fileName}_flavor.dart';",
    );
    await diFile.writeAsString(content);
    ConsoleOutput.log(successOutput: '$fileName flavor added to flavor.dart');
  }

  /// Returns the template directory for generating files.
  Directory _getTemplateDirectory() {
    final currentUri = Platform.script;
    // final absolutePath = Directory(currentUri.toFilePath()).parent.parent.parent.parent.path;
    // final dir = Directory("$absolutePath/hosted/pub.dev/flutter_clean_cli-$version/lib/templates/create_data_module");
    final absolutePath = Directory(currentUri.toFilePath()).parent.parent.path;
    final dir = Directory("$absolutePath/lib/templates/create_network_manager");
    if (!dir.existsSync()) {
      ConsoleOutput.log(errorOutput: 'Error: Template does not exist in ${dir.path}');
      exit(1);
    } else {
      return dir;
    }
  }

  File _getFlavorFile() {
    final currentDir = Directory.current.path;
    final flavorFile = File('$currentDir/lib/presentation/flavor/flavor.dart');
    if (!flavorFile.existsSync()) {
      ConsoleOutput.log(errorOutput: 'Error: $flavorFile does not exist');
      exit(1);
    } else {
      return flavorFile;
    }
  }
}