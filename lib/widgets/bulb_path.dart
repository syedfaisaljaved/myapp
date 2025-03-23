import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

class LightbulbPathProvider extends NeumorphicPathProvider {
  @override
  bool shouldReclip(NeumorphicPathProvider oldClipper) {
    return true;
  }

  @override
  Path getPath(Size size) {
    Path path = Path();
    final double _xScaling = size.width / 800;
    final double _yScaling = size.height / 800;

    // Path number 1 - Main lightbulb shape
    path = Path();
    path.moveTo(400 * _xScaling, 4.5 * _yScaling);
    path.cubicTo(
        221.1 * _xScaling, 4.5 * _yScaling,
        75.6 * _xScaling, 146.7 * _yScaling,
        75.6 * _xScaling, 321.5 * _yScaling
    );
    path.cubicTo(
        75.6 * _xScaling, 415.8 * _yScaling,
        117.8 * _xScaling, 504 * _yScaling,
        191.6 * _xScaling, 564.5 * _yScaling
    );
    path.cubicTo(
        194.1 * _xScaling, 566.9 * _yScaling,
        196.8 * _xScaling, 569.1 * _yScaling,
        199.8 * _xScaling, 571 * _yScaling
    );
    path.cubicTo(
        233.2 * _xScaling, 593.6 * _yScaling,
        253.2 * _xScaling, 624.3 * _yScaling,
        253.2 * _xScaling, 653.3 * _yScaling
    );
    path.cubicTo(
        253.2 * _xScaling, 689.1 * _yScaling,
        282.2 * _xScaling, 718.2 * _yScaling,
        318.1 * _xScaling, 718.2 * _yScaling
    );
    path.lineTo(482 * _xScaling, 718.2 * _yScaling);
    path.cubicTo(
        517.8 * _xScaling, 718.2 * _yScaling,
        546.9 * _xScaling, 689.2 * _yScaling,
        546.9 * _xScaling, 653.3 * _yScaling
    );
    path.cubicTo(
        546.9 * _xScaling, 624.4 * _yScaling,
        566.9 * _xScaling, 593.6 * _yScaling,
        600.3 * _xScaling, 571 * _yScaling
    );
    path.cubicTo(
        603.2 * _xScaling, 569.1 * _yScaling,
        605.8 * _xScaling, 567 * _yScaling,
        608.3 * _xScaling, 564.7 * _yScaling
    );
    path.cubicTo(
        682.2 * _xScaling, 504.3 * _yScaling,
        724.5 * _xScaling, 415.9 * _yScaling,
        724.5 * _xScaling, 321.5 * _yScaling
    );
    path.cubicTo(
        724.4 * _xScaling, 146.8 * _yScaling,
        578.9 * _xScaling, 4.5 * _yScaling,
        400 * _xScaling, 4.5 * _yScaling
    );

    // Filament detail
    path.moveTo(400 * _xScaling, 166.7 * _yScaling);
    path.cubicTo(
        310.6 * _xScaling, 166.7 * _yScaling,
        237.8 * _xScaling, 239.5 * _yScaling,
        237.8 * _xScaling, 328.9 * _yScaling
    );
    path.cubicTo(
        237.8 * _xScaling, 346.8 * _yScaling,
        223.3 * _xScaling, 361.3 * _yScaling,
        205.4 * _xScaling, 361.3 * _yScaling
    );
    path.cubicTo(
        187.5 * _xScaling, 361.3 * _yScaling,
        173 * _xScaling, 346.8 * _yScaling,
        173 * _xScaling, 328.9 * _yScaling
    );
    path.cubicTo(
        173 * _xScaling, 203.7 * _yScaling,
        274.9 * _xScaling, 101.8 * _yScaling,
        400.1 * _xScaling, 101.8 * _yScaling
    );
    path.cubicTo(
        418 * _xScaling, 101.8 * _yScaling,
        432.5 * _xScaling, 116.3 * _yScaling,
        432.5 * _xScaling, 134.2 * _yScaling
    );
    path.cubicTo(
        432.5 * _xScaling, 152.1 * _yScaling,
        417.9 * _xScaling, 166.7 * _yScaling,
        400 * _xScaling, 166.7 * _yScaling
    );

    // Path number 2 - Base of the lightbulb
    path.moveTo(517.3 * _xScaling, 795.5 * _yScaling);
    path.lineTo(282.7 * _xScaling, 795.5 * _yScaling);
    path.cubicTo(
        273 * _xScaling, 795.5 * _yScaling,
        265.1 * _xScaling, 787.6 * _yScaling,
        265.1 * _xScaling, 777.9 * _yScaling
    );
    path.lineTo(265.1 * _xScaling, 767.4 * _yScaling);
    path.cubicTo(
        265.1 * _xScaling, 757.7 * _yScaling,
        273 * _xScaling, 749.8 * _yScaling,
        282.7 * _xScaling, 749.8 * _yScaling
    );
    path.lineTo(517.4 * _xScaling, 749.8 * _yScaling);
    path.cubicTo(
        527.1 * _xScaling, 749.8 * _yScaling,
        535 * _xScaling, 757.7 * _yScaling,
        535 * _xScaling, 767.4 * _yScaling
    );
    path.lineTo(535 * _xScaling, 777.9 * _yScaling);
    path.cubicTo(
        534.9 * _xScaling, 787.5 * _yScaling,
        527 * _xScaling, 795.5 * _yScaling,
        517.3 * _xScaling, 795.5 * _yScaling
    );

    return path..close();
  }

  @override
  bool get oneGradientPerPath => true;
}