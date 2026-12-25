import 'package:grouport/core/ui.dart';

/// Motion language of the app: calm, soft and unhurried.
///
/// Everything eases out slowly, nothing bounces hard, and elements arrive a
/// few pixels below their resting place before they settle.
class Motion {
  /// Long, gentle ease out. Used for almost every entrance.
  static const Curve calm = Cubic(0.22, 1.0, 0.36, 1.0);

  /// Slightly firmer ease for things that move across the screen.
  static const Curve glide = Cubic(0.32, 0.72, 0.0, 1.0);

  /// Symmetric ease for loops (breathing, drifting).
  static const Curve breathe = Cubic(0.45, 0.0, 0.55, 1.0);

  /// Soft spring used when a pressed element lets go.
  static const Curve release = Cubic(0.18, 1.35, 0.4, 1.0);

  static const Duration instant = Duration(milliseconds: 140);
  static const Duration quick = Duration(milliseconds: 240);
  static const Duration base = Duration(milliseconds: 420);
  static const Duration slow = Duration(milliseconds: 640);
  static const Duration page = Duration(milliseconds: 560);
  static const Duration sheet = Duration(milliseconds: 520);

  /// Delay between items of a staggered list.
  static const Duration step = Duration(milliseconds: 55);

  static Duration stagger(int index, {Duration start = Duration.zero}) =>
      start + step * index.clamp(0, 12);
}
