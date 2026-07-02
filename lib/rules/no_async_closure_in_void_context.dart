import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/error/error.dart';

class NoAsyncClosureInVoidContext extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_async_closure_in_void_context',
    'Do not pass a function that returns a Future into a parameter expecting a void function.',
    correctionMessage: 'Change the parameter type to return Future<void>, or remove the async/expression return.',
  );

  NoAsyncClosureInVoidContext()
    : super(
        name: 'no_async_closure_in_void_context',
        description: 'Prevents unawaited future closures in void callbacks.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    final visitor = _Visitor(this);
    registry.addFunctionExpression(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final AnalysisRule _rule;

  _Visitor(this._rule);

  @override
  void visitFunctionExpression(FunctionExpression node) {
    final staticType = node.staticType;

    // Check if the anonymous closure evaluates to or returns a Future.
    if (staticType is FunctionType && staticType.returnType.isDartAsyncFuture) {
      // Look up through the parent if it is a named parameter argument.
      final parent = node.parent;
      final argumentExpression = parent is NamedExpression ? parent : node;

      // Extract the expected parameter signature using correspondingParameter.
      final parameterElement = argumentExpression.correspondingParameter;
      final expectedType = parameterElement?.type;

      // Verify if the slot it is being passed to explicitly expects 'void'.
      if (expectedType is FunctionType && expectedType.returnType is VoidType) {
        // Trigger the lint directly at the node using the rule instance API.
        _rule.reportAtNode(node);
      }
    }
  }
}
