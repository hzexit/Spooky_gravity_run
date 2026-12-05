class LevelRules {
  static const double col = 64;
  static const int pad = 3;
  static const int minSwitchCols = 6;
}

class Chunk {
  final String name;
  final List<String> rows;
  int get width => rows[0].length;

  Chunk(this.name, List<String> body) : rows = _pad(body);

  static List<String> _pad(List<String> body) {
    final p = '.' * LevelRules.pad;
    return body.map((r) => '$p$r$p').toList();
  }
}

String? checkRows(List<String> rows) {
  if (rows.length != 3) return 'Must have exactly 3 rows';
  final w = rows[0].length;
  for (final r in rows) {
    if (r.length != w) return 'Rows must all have the same length';
  }
  final top = rows[0], mid = rows[1], bot = rows[2];

  int? lastCol;
  String? lastSide;

  for (var i = 0; i < w; i++) {
    if (!'.vc'.contains(top[i])) return 'Invalid character in top row at column $i';
    if (!'.c'.contains(mid[i])) return 'Invalid character in middle row at column $i';
    if (!'.^c'.contains(bot[i])) return 'Invalid character in bottom row at column $i';

    if (top[i] == 'v' && bot[i] == '^') {
      return 'Column $i has spikes on both sides';
    }

    final side = top[i] == 'v' ? 'C' : (bot[i] == '^' ? 'F' : null);
    if (side != null) {
      if (lastSide != null &&
          side != lastSide &&
          i - lastCol! < LevelRules.minSwitchCols) {
        return 'Spikes on opposite sides are too close (column $lastCol -> $i)';
      }
      lastSide = side;
      lastCol = i;
    }

    for (var d = -1; d <= 1; d++) {
      final j = i + d;
      if (j < 0 || j >= w) continue;
      if (top[i] == 'c' && top[j] == 'v') return 'Candy next to ceiling spike at column $i';
      if (bot[i] == 'c' && bot[j] == '^') return 'Candy next to floor spike at column $i';
    }
  }
  return null;
}

final easyChunks = <Chunk>[
  Chunk('floor spike, candy above', [
    '.ccc.',
    '.....',
    '..^..',
  ]),
  Chunk('ceiling spike, candy below', [
    '..v..',
    '.....',
    '.ccc.',
  ]),
  Chunk('candy only', [
    'ccc....',
    '..c.c..',
    '....ccc',
  ]),
  Chunk('double floor spike', [
    '.cccc.',
    '......',
    '..^^..',
  ]),
];

final mediumChunks = <Chunk>[
  Chunk('floor then ceiling', [
    '......v',
    '...c...',
    '^......',
  ]),
  Chunk('zigzag 3', [
    '.......v......',
    '....c.....c...',
    '.^...........^',
  ]),
  Chunk('ceiling pair, floor candy', [
    '..vv....',
    '........',
    '..cccc..',
  ]),
  Chunk('floor spikes apart, candy above', [
    '.cccccc.',
    '........',
    '..^..^..',
  ]),
  Chunk('ceiling-floor-ceiling', [
    'v...........v',
    '...c.....c...',
    '......^......',
  ]),
];

final hardChunks = <Chunk>[
  Chunk('zigzag 4', [
    '......v...........v',
    '...c.....c.....c...',
    '^...........^......',
  ]),
  Chunk('pairs and switches', [
    '........v.v......',
    '.....c.......c...',
    '^.^.............^',
  ]),
  Chunk('long hold', [
    'cccc.....vvvv',
    '.............',
    '^^^^.....cccc',
  ]),
];

final allChunks = <Chunk>[...easyChunks, ...mediumChunks, ...hardChunks];