class DocCommand {
  final String name;
  final String definition;
  final String syntax;
  final String example;
  final String result;
  final String remarks;
  final String commonErrors;
  final String compatibility;

  DocCommand({
    required this.name,
    required this.definition,
    required this.syntax,
    required this.example,
    required this.result,
    required this.remarks,
    required this.commonErrors,
    required this.compatibility,
  });
}
