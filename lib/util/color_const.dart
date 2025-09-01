import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

Color baseColor(BuildContext context) => NeumorphicTheme.of(context)!.current!.baseColor;
Color teal800(BuildContext context) => NeumorphicTheme.currentTheme(context).accentColor;
Color whiteBlack(BuildContext context) => NeumorphicTheme.isUsingDark(context) ? NeumorphicTheme.of(context)!.current!.baseColor : Colors.black87;
Color blackWhite(BuildContext context) => NeumorphicTheme.isUsingDark(context) ? NeumorphicTheme.of(context)!.current!.accentColor : Colors.black87;
Color tealWhite(BuildContext context) => NeumorphicTheme.isUsingDark(context) ? Colors.teal : teal800(context);
Color white(BuildContext context) => NeumorphicTheme.isUsingDark(context) ? Colors.black87 : Colors.white;

extension ColorUtils on Color {

  int toInt() {
    final alpha = (a * 255).toInt();
    final red = (r * 255).toInt();
    final green = (g * 255).toInt();
    final blue = (b * 255).toInt();
    // Combine the components into a single int using bit shifting
    return (alpha << 24) | (red << 16) | (green << 8) | blue;
  }
}