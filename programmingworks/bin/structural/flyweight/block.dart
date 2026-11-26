import 'block_type.dart';

class Block {
  final int x, y, z;
  final BlockType type;

  Block(this.x, this.y, this.z, this.type);

  void render() =>
      print('${type.name} (${type.color}, ${type.texture}) -> ($x, $y, $z)');
}
