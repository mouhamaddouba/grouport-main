import 'package:grouport/core/ui.dart';

/// "Shared Lane" colour system.
///
/// Warm paper surfaces, a calm indigo lane colour, an amber signal for points
/// and stars, and a sage tone for anything that means "go".
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.canvas,
    required this.surface,
    required this.surfaceSoft,
    required this.surfaceSunk,
    required this.ink,
    required this.inkSoft,
    required this.inkMuted,
    required this.line,
    required this.lane,
    required this.laneDeep,
    required this.laneSoft,
    required this.onLane,
    required this.amber,
    required this.amberSoft,
    required this.sage,
    required this.sageSoft,
    required this.coral,
    required this.coralSoft,
    required this.shadow,
    required this.mapLand,
    required this.mapBlock,
    required this.mapWater,
    required this.mapPark,
    required this.mapRoad,
    required this.mapAvenue,
    required this.isDark,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceSoft;
  final Color surfaceSunk;
  final Color ink;
  final Color inkSoft;
  final Color inkMuted;
  final Color line;
  final Color lane;
  final Color laneDeep;
  final Color laneSoft;
  final Color onLane;
  final Color amber;
  final Color amberSoft;
  final Color sage;
  final Color sageSoft;
  final Color coral;
  final Color coralSoft;
  final Color shadow;
  final Color mapLand;
  final Color mapBlock;
  final Color mapWater;
  final Color mapPark;
  final Color mapRoad;
  final Color mapAvenue;
  final bool isDark;

  static const AppPalette light = AppPalette(
    canvas: Color(0xFFF4F1EA),
    surface: Color(0xFFFFFFFF),
    surfaceSoft: Color(0xFFFAF8F3),
    surfaceSunk: Color(0xFFEDE9E0),
    ink: Color(0xFF161D2B),
    inkSoft: Color(0xFF545D6C),
    inkMuted: Color(0xFF969CA6),
    line: Color(0xFFE6E1D6),
    lane: Color(0xFF3540D8),
    laneDeep: Color(0xFF232A9E),
    laneSoft: Color(0xFFE8E9FC),
    onLane: Color(0xFFFFFFFF),
    amber: Color(0xFFEE9B2F),
    amberSoft: Color(0xFFFCEFD9),
    sage: Color(0xFF2E9A78),
    sageSoft: Color(0xFFDFF2EA),
    coral: Color(0xFFDF5A4E),
    coralSoft: Color(0xFFFBE4E1),
    shadow: Color(0x1F1C2233),
    mapLand: Color(0xFFEFEAE0),
    mapBlock: Color(0xFFE6E0D3),
    mapWater: Color(0xFFCFE1E6),
    mapPark: Color(0xFFDCE7D0),
    mapRoad: Color(0xFFFFFFFF),
    mapAvenue: Color(0xFFF8E7C8),
    isDark: false,
  );

  static const AppPalette dark = AppPalette(
    canvas: Color(0xFF0F121A),
    surface: Color(0xFF181C26),
    surfaceSoft: Color(0xFF1D2230),
    surfaceSunk: Color(0xFF131720),
    ink: Color(0xFFF2EFE8),
    inkSoft: Color(0xFFB4B8C2),
    inkMuted: Color(0xFF7C818D),
    line: Color(0xFF2A303D),
    lane: Color(0xFF7D86FF),
    laneDeep: Color(0xFF5560F0),
    laneSoft: Color(0xFF242A4A),
    onLane: Color(0xFF0F121A),
    amber: Color(0xFFF4B256),
    amberSoft: Color(0xFF3A2E1C),
    sage: Color(0xFF4CC29C),
    sageSoft: Color(0xFF1A3229),
    coral: Color(0xFFF07A6E),
    coralSoft: Color(0xFF3A2220),
    shadow: Color(0x66000000),
    mapLand: Color(0xFF151923),
    mapBlock: Color(0xFF1B202C),
    mapWater: Color(0xFF16283A),
    mapPark: Color(0xFF17261F),
    mapRoad: Color(0xFF262C3A),
    mapAvenue: Color(0xFF3A3326),
    isDark: true,
  );

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      canvas: l(canvas, other.canvas),
      surface: l(surface, other.surface),
      surfaceSoft: l(surfaceSoft, other.surfaceSoft),
      surfaceSunk: l(surfaceSunk, other.surfaceSunk),
      ink: l(ink, other.ink),
      inkSoft: l(inkSoft, other.inkSoft),
      inkMuted: l(inkMuted, other.inkMuted),
      line: l(line, other.line),
      lane: l(lane, other.lane),
      laneDeep: l(laneDeep, other.laneDeep),
      laneSoft: l(laneSoft, other.laneSoft),
      onLane: l(onLane, other.onLane),
      amber: l(amber, other.amber),
      amberSoft: l(amberSoft, other.amberSoft),
      sage: l(sage, other.sage),
      sageSoft: l(sageSoft, other.sageSoft),
      coral: l(coral, other.coral),
      coralSoft: l(coralSoft, other.coralSoft),
      shadow: l(shadow, other.shadow),
      mapLand: l(mapLand, other.mapLand),
      mapBlock: l(mapBlock, other.mapBlock),
      mapWater: l(mapWater, other.mapWater),
      mapPark: l(mapPark, other.mapPark),
      mapRoad: l(mapRoad, other.mapRoad),
      mapAvenue: l(mapAvenue, other.mapAvenue),
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;

  TextTheme get text => Theme.of(this).textTheme;
}

/// Soft, layered shadow used for every floating surface.
List<BoxShadow> softShadow(AppPalette p, {double lift = 1}) => [
  BoxShadow(
    color: p.shadow.withValues(alpha: p.shadow.a * 0.55),
    blurRadius: 6 * lift,
    offset: Offset(0, 2 * lift),
  ),
  BoxShadow(
    color: p.shadow,
    blurRadius: 28 * lift,
    offset: Offset(0, 12 * lift),
    spreadRadius: -6,
  ),
];
