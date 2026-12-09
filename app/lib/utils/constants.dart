import 'package:material_ui/material_ui.dart';
import 'dart:math' as math;
import 'dart:ui' show ColorSpace;

enum Ruleset {
  rules2024,
  rules2025,
}
const latestRuleset = Ruleset.rules2025;

const Color background = Color.fromARGB(255, 255, 255, 255);
const Color control = Color.fromARGB(255, 227, 232, 236);
const Color scrim = Color.fromARGB(64, 0, 0, 0);
const Color textColor = Color.fromARGB(255, 0, 0, 0);

const Map<Ruleset, Color> seasonColors = {
  Ruleset.rules2024: Color.fromARGB(255, 101, 89, 245),
  Ruleset.rules2025: Color(0xFFE0B45B),
};

const TextStyle primaryStyle = TextStyle(
  inherit: false,
  fontFamily: 'Roboto',
  color: textColor,
  fontSize: 14.0,
);

const TextStyle headingStyle = TextStyle(
  inherit: false,
  fontFamily: 'Roboto',
  color: textColor,
  fontSize: 20.0,
  fontWeight: FontWeight.bold,
);

const double minimumReasonableWidth = 500.0;
const double indent = 20.0;
const double spacing = 8.0;

const Duration animationDuration = Duration(milliseconds: 150);

const TextStyle bold = TextStyle(fontWeight: FontWeight.bold);
const TextStyle italic = TextStyle(fontStyle: FontStyle.italic);
const TextStyle red = TextStyle(color: Colors.red);
TextStyle small(BuildContext context) => DefaultTextStyle.of(context).style.apply(fontSizeFactor: 0.75);
TextStyle tiny(BuildContext context) => DefaultTextStyle.of(context).style.apply(fontSizeFactor: 0.66);

const double teamListElevation = 3.0;
const ShapeBorder teamListCardShape = BeveledRectangleBorder(
  borderRadius: BorderRadius.all(
    Radius.circular(4.0),
  ),
);

const String css = '''
table { border-collapse: collapse; border: hidden; }
th, td { border: solid thin; padding: 0.25em; text-align: left; }
h1 { margin: 0 0 0.25rem 0; }
h2 { margin: 1rem 0 0.5rem 0; }
h3 { margin: 0 0 0.5rem 0; }
p { margin: 0 0 1rem 0; }
li:not([value]) { list-style-type: disc; }
blockquote { margin: 2em 0 0.5em 0; }
h2 + blockquote, h3 + blockquote { margin-top: 0; }
''';

const String eventHelp = 'Event On-Call Support # 603-206-2412';
const String appHelp = 'App support is available on the "FTC JA Assistant" Slack, or by emailing ftc.jaa@gmail.com.';
const String bullet = '•';
const String autonominated = 'Autonominated';

/// Returns [color] with its linear-light intensity scaled by [factor], in extended sRGB.
/// A factor above 1.0 can give channel values above 1.0, which wide-gamut/HDR displays can show.
Color _brightenLinear(Color color, double factor) {
  final Color c = color.withValues(colorSpace: ColorSpace.extendedSRGB);
  double toLinear(double v) {
    final double a = v.abs();
    final double l = a <= 0.04045 ? a / 12.92 : math.pow((a + 0.055) / 1.055, 2.4).toDouble();
    return v < 0 ? -l : l;
  }
  double toEncoded(double l) {
    final double a = l.abs();
    final double v = a <= 0.0031308 ? a * 12.92 : 1.055 * math.pow(a, 1 / 2.4).toDouble() - 0.055;
    return l < 0 ? -v : v;
  }
  return Color.from(
    alpha: c.a,
    red: toEncoded(toLinear(c.r) * factor),
    green: toEncoded(toLinear(c.g) * factor),
    blue: toEncoded(toLinear(c.b) * factor),
    colorSpace: ColorSpace.extendedSRGB,
  );
}

final Color hdrYellow = _brightenLinear(Colors.yellow, 1.5);