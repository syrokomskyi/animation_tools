import 'dart:io' show Directory, File;

import 'package:animation_tools/spine/spine_animation_tools.dart';
import 'package:test/test.dart';

void main() async {
  const sourceFolder = 'owl';
  const sourcePath = 'test/data/$sourceFolder';

  final tempPath = Directory.systemTemp.createTempSync().path;
  const copyFolder = '${sourceFolder}_75';
  final copyPath = '$tempPath/test/data/$copyFolder';

  final tools = SpineAnimationTools(sourcePath);
  await tools.copy(copyPath);

  test('SpineAnimationTools copy', () async {
    expect(Directory(copyPath).existsSync(), true);
    expect(File('$copyPath/$copyFolder.atlas').existsSync(), true);
    expect(File('$copyPath/$copyFolder.json').existsSync(), true);
    expect(File('$copyPath/$copyFolder.webp').existsSync(), true);

    final s = File('$copyPath/$copyFolder.atlas').readAsStringSync();
    expect(s.isNotEmpty, true);
    expect(s.contains('$copyFolder.webp'), true);
    expect(s.contains('$sourceFolder.webp'), false);
  });
  test('SpineAnimationTools copy rejects an overlapping destination', () async {
    final temp = Directory.systemTemp.createTempSync('animation_tools_copy');
    addTearDown(() => temp.deleteSync(recursive: true));
    final source = Directory('${temp.path}/owl')..createSync();
    for (final extension in ['atlas', 'json', 'webp']) {
      File(
        'test/data/owl/owl.$extension',
      ).copySync('${source.path}/owl.$extension');
    }
    final overlapping = SpineAnimationTools(source.path);

    await expectLater(
      overlapping.copy(source.path),
      throwsA(const TypeMatcher<ArgumentError>()),
    );
    expect(File('${source.path}/owl.json').existsSync(), isTrue);
  });
}
