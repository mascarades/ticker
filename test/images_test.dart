import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:custom_library/resources/resources.dart';

void main() {
  test('images assets test', () {
    expect(File(Images.timer).existsSync(), isTrue);
    expect(File(Images.cup).existsSync(), isTrue);
    expect(File(Images.cup2).existsSync(), isTrue);
    expect(File(Images.ice1).existsSync(), isTrue);
    expect(File(Images.ice2).existsSync(), isTrue);
    expect(File(Images.ice3).existsSync(), isTrue);
    expect(File(Images.mint).existsSync(), isTrue);
    expect(File(Images.spoon).existsSync(), isTrue);
  });
}
