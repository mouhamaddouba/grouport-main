import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// A soft gradient circle with the person's initials.
/// The colours come from the name, so a person always looks the same.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.name = '',
    this.size = 44,
    this.ring = false,
  });

  final String name;
  final double size;
  final bool ring;

  static const List<List<Color>> _tones = [
    [Color(0xFFB9BEFF), Color(0xFF6C74F0)],
    [Color(0xFFFFD49A), Color(0xFFEE9B2F)],
    [Color(0xFFA9E3CC), Color(0xFF2E9A78)],
    [Color(0xFFF7B9B1), Color(0xFFDF5A4E)],
    [Color(0xFFCFC2F5), Color(0xFF8565D8)],
    [Color(0xFFB6DCEB), Color(0xFF3B8DB3)],
  ];

  String get _initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '•';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    // A zero-width non-joiner keeps Arabic initials as two separate letters.
    return '${parts.first.characters.first}\u200C${parts[1].characters.first}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final hash = name.codeUnits.fold<int>(7, (a, b) => (a * 31 + b) & 0xFFFF);
    final tone = _tones[hash % _tones.length];
    final p = context.palette;
    return Container(
      width: size,
      height: size,
      padding: ring ? EdgeInsets.all(size * 0.05) : null,
      decoration: ring
          ? BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: tone[1].withValues(alpha: 0.5),
                width: 1.4,
              ),
            )
          : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: tone,
          ),
          boxShadow: [
            BoxShadow(
              color: tone[1].withValues(alpha: p.isDark ? 0.3 : 0.22),
              blurRadius: size * 0.3,
              offset: Offset(0, size * 0.1),
            ),
          ],
        ),
        child: Center(
          child: Text(
            _initials,
            style: TextStyle(
              fontFamily: 'Readex Pro',
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: size * 0.36,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
