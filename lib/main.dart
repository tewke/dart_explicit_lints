import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';
import 'package:dart_explicit_lints/rules/no_async_closure_in_void_context.dart';

class DartExplicitLintsPlugin extends Plugin {
  @override
  String get name => 'dart_explicit_lints';

  @override
  void register(PluginRegistry registry) {
    registry.registerLintRule(NoAsyncClosureInVoidContext());
  }
}

final plugin = DartExplicitLintsPlugin();
