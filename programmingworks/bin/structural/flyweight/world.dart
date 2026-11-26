import 'block.dart';
import 'block_factory.dart';

class World {
  final List<Block> blocks = [];

  void addBlock(int x, int y, int z, String name) =>
      blocks.add(Block(x, y, z, BlockFactory.getType(name)));

  void render() {
    for (final block in blocks) {
      block.render();
    }
    print('Bloklar: ${blocks.length}, noyob BlockType: ${BlockFactory.count}');
  }
}
