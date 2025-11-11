import '../models/trend_report.dart';

class ParserService {
  // Very light parser that looks for known headings and bullet lists.
  TrendReport parse(String date, String region, String md) {
    // Extract sections by headings
    String section(String title) {
      final pattern = RegExp(r'^\s*\*\*?' + RegExp.escape(title) + r'\*\*?\s*$', multiLine: true, caseSensitive: false);
      final matches = pattern.allMatches(md).toList();
      if (matches.isEmpty) {
        // fallback for markdown ## title style
        final alt = RegExp(r'^\s*##\s*' + RegExp.escape(title) + r'\s*$', multiLine: true, caseSensitive: false);
        final am = alt.allMatches(md).toList();
        if (am.isEmpty) return '';
        final start = am.first.end;
        final end = _nextHeadingIndex(md, start);
        return md.substring(start, end).trim();
      } else {
        final start = matches.first.end;
        final end = _nextHeadingIndex(md, start);
        return md.substring(start, end).trim();
      }
    }

    final summary = section("Today's Trend Summary");
    final ideasRaw = section("10 Video Ideas");
    final hooksRaw = section("10 Thumbnail Text Hooks");
    final outline = section("Best Single Idea: Script Outline");

    List<String> _bullets(String block) {
      final lines = block.split('\n');
      final bullets = <String>[];
      for (final l in lines) {
        final s = l.trim();
        if (s.startsWith('- ') || s.startsWith('* ') || RegExp(r'^\d+\.').hasMatch(s)) {
          bullets.add(s.replaceFirst(RegExp(r'^[-*]\s+'), '').replaceFirst(RegExp(r'^\d+\.\s+'), ''));
        }
      }
      return bullets;
    }

    final ideas = _bullets(ideasRaw);
    final hooks = _bullets(hooksRaw);

    return TrendReport(
      date: date,
      region: region,
      videoCount: 0,
      summary: summary,
      ideas: ideas,
      thumbnailHooks: hooks,
      scriptOutline: outline,
      topVideos: const [],
    );
  }

  int _nextHeadingIndex(String md, int start) {
    final rest = md.substring(start);
    final m = RegExp(r'^(#+\s+.+)|(^\s*\*\*.+\*\*\s*$)', multiLine: true).firstMatch(rest);
    if (m == null) return md.length;
    return start + m.start;
  }
}
