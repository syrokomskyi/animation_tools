import 'dart:io';

import 'package:animation_tools/spine/spine_animation_tools.dart';
import 'package:animation_tools/spine/spine_skeleton_json.dart';
import 'package:test/test.dart';

import 'expect_json_helper.dart';

void main() async {
  const sourceFolder = 'owl';
  const sourcePath = 'test/data/$sourceFolder';

  final tempPath = Directory.systemTemp.createTempSync().path;
  const expectedFolder = '${sourceFolder}_move_animation_expected';
  const expectedPath = 'test/data/$expectedFolder';
  const animationMoveFrom = 'idle_offset';
  const animationMoveTo = 'idle';

  const copyFolder = '${sourceFolder}_move_animation';
  final copyPath = '$tempPath/test/data/$copyFolder';
  final tools = SpineAnimationTools(sourcePath);
  await tools.copy(copyPath);

  test('SpineAnimationTools move_animation', () async {
    await tools.moveAnimation(animationMoveFrom, animationMoveTo);

    final json = SpineSkeletonJson.path(tools.pathToFileSkeleton).json;
    final ejson = SpineSkeletonJson.path(
      '$expectedPath/${tools.fileSkeleton}',
    ).json;

    final e = ExpectJsonHelper(json, ejson);
    e.test('animations');
    e.test('');
  });
  test('SpineSkeletonJson moveAnimation ignores a missing source key', () {
    final temp = Directory.systemTemp.createTempSync('animation_tools_move');
    addTearDown(() => temp.deleteSync(recursive: true));
    final file = File('${temp.path}/owl.json')
      ..writeAsBytesSync(File('$sourcePath/owl.json').readAsBytesSync());
    final skeleton = SpineSkeletonJson(file);

    final moved = skeleton.moveAnimation('missing', 'target');

    expect((moved['animations'] as Map).containsKey('target'), isFalse);
  });
  test(
    'SpineAnimationTools moveAnimation keeps a missing source absent',
    () async {
      final temp = Directory.systemTemp.createTempSync('animation_tools_move');
      addTearDown(() => temp.deleteSync(recursive: true));
      final source = Directory('${temp.path}/owl')..createSync();
      for (final extension in ['atlas', 'json', 'webp']) {
        File(
          'test/data/owl/owl.$extension',
        ).copySync('${source.path}/owl.$extension');
      }
      final missing = SpineAnimationTools(source.path);

      await missing.moveAnimation('missing', 'target');

      final animations =
          (SpineSkeletonJson(
                File(missing.pathToFileSkeleton),
              ).json['animations']
              as Map);
      expect(animations.containsKey('target'), isFalse);
      expect(animations.containsKey('idle_offset'), isTrue);
    },
  );
}
