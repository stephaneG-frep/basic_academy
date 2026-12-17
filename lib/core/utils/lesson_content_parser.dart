/// Découpe le contenu d'une leçon en blocs de texte et blocs de code BASIC.
///
/// Les leçons mélangent explications et programmes dans une même chaîne ; les
/// lignes de code sont reconnues à leur forme (mot-clé BASIC en majuscules,
/// affectation, commentaire).
class LessonBlock {
  final String text;
  final bool isCode;

  const LessonBlock(this.text, {required this.isCode});
}

final _keywordLine = RegExp(
  r"^(\d+ )?(PRINT|INPUT|LINE INPUT|LET|IF|ELSEIF|ELSE|END|FOR|NEXT|WHILE|WEND|"
  r'DO|LOOP|EXIT|DIM|REDIM|CONST|SELECT CASE|CASE|SUB|FUNCTION|CALL|RETURN|'
  r'GOSUB|GOTO|OPEN|CLOSE|WRITE|GET|PUT|TYPE|DECLARE|RANDOMIZE|REM|CLS|'
  r'LOCATE|COLOR|SHARED|STATIC|READ|DATA|RESTORE|ON ERROR|RESUME|SCREEN|'
  r'PSET|LINE|CIRCLE|SWAP|ENUM|DEF|SLEEP|BEEP|KILL|NAME|OPTION|PUBLIC|PRIVATE|'
  r"CONSTRUCTOR|SYSTEM|ERASE|SEEK|DESTRUCTOR|PROPERTY|EXTENDS|MID\$)(?![\wÀ-ÿ])",
);
final _assignment =
    RegExp(r'^[A-Za-z_][\w.]*[$%&!#]?(\([^=]*\))?(\.\w+)? = \S');
final _field = RegExp(r'^[A-Za-z_]\w*(\([^)]*\))? AS [A-Z]');
final _comment = RegExp(r"^'(?!\w+')");
final _ifThen = RegExp(r'^(\d+ )?(ELSE)?IF .+ THEN\b');
final _caseElse = RegExp(r'^CASE ELSE\b');
final _call = RegExp(r'^[A-Za-z_]\w*(\([^:]*\))?$');

// Une explication qui commence par un mot-clé : « PRINT affiche... »,
// « IF : teste... », « FOR → ... », « LET est facultatif ».
final _prose = RegExp(
  r"^(\d+ )?[A-Z]+( [A-Z]+)?\$?( ?[:→—–]| - |, | (est|sont|et|ou|en|de|du|des|la|le|les|un|une|pour|avec|sans|dans|permet|affiche|lit|ne|vs|doit|peut|fait|sert|crée|retourne|renvoie|fonctionne|sort|= tant|= tout|= jusqu|# écrit)\b)",
);

// Flèches, « × », phrase terminée par un point ou annonce finissant par « : ».
final _sentence = RegExp(r"[→←×]|^[^'\x22]*(\.| :)$");

bool isBasicCodeLine(String line) {
  final t = line.trim();
  if (_sentence.hasMatch(t)) return false;
  if (_comment.hasMatch(t) || _field.hasMatch(t)) return true;
  if (_ifThen.hasMatch(t)) return true;
  if (_caseElse.hasMatch(t)) return !t.contains('attrape');
  if (_prose.hasMatch(t)) return false;
  return _assignment.hasMatch(t) || _keywordLine.hasMatch(t);
}

List<LessonBlock> parseLessonContent(String content) {
  final blocks = <LessonBlock>[];
  final buffer = <String>[];
  var inCode = false;

  void flush() {
    final text = buffer.join('\n').replaceAll(RegExp(r'^\n+|\s+$'), '');
    if (text.isNotEmpty) blocks.add(LessonBlock(text, isCode: inCode));
    buffer.clear();
  }

  final lines = content.split('\n');
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    final nextIsCode = i + 1 < lines.length && isBasicCodeLine(lines[i + 1]);
    // Une ligne vide ou un appel de SUB (`AfficherMenu`) reste dans un
    // programme si du code la suit.
    final isCode = line.trim().isEmpty || _call.hasMatch(line.trim())
        ? isBasicCodeLine(line) || (inCode && nextIsCode)
        : isBasicCodeLine(line);
    if (isCode != inCode && line.trim().isNotEmpty) {
      flush();
      inCode = isCode;
    }
    buffer.add(line);
  }
  flush();
  return blocks;
}
