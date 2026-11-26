import 'block_type.dart';

class BlockFactory {
  static final Map<String, BlockType> _types = {};

  static const _colors = {
    'Grass': 'yashil',
    'Stone': 'kulrang',
    'Dirt': 'jigarrang',
    'Water': 'kok',
  };

  static BlockType getType(String name) => _types.putIfAbsent(
        name,
        () => BlockType(name, '${name.toLowerCase()}.png', _colors[name] ?? 'nomalum'),
      );

  static int get count => _types.length;
}
