import 'package:flutter_clean_cli/options/create/create_enum.dart';
import 'package:flutter_clean_cli/options/create/data_module/create_data_module.dart';
import 'package:flutter_clean_cli/options/create/network_manager/create_network_manager.dart';
import 'package:flutter_clean_cli/options/create/project/create_project.dart';
import 'package:flutter_clean_cli/options/interface/options.dart';
import '../../utils/console_output.dart';

class CreateOptions extends Options {
  @override
  List<Create> get options => [Create.project, Create.dataModule, Create.networkManager];

  @override
  void onSelectedOptions(Enum option) async {
    switch (option) {
      case Create.project:
        CreateProject().execute();
        break;
      case Create.dataModule:
        CreateDataModule().execute();
        break;
      case Create.networkManager:
        CreateNetworkManager().execute();
      default:
        ConsoleOutput.log(errorOutput: "Invalid option selected");
    }
  }

  
}