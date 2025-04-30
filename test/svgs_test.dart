import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:custom_library/resources/resources.dart';

void main() {
  test('svgs assets test', () {
    expect(File(Svgs.apple).existsSync(), isTrue);
    expect(File(Svgs.bell).existsSync(), isTrue);
    expect(File(Svgs.burger).existsSync(), isTrue);
    expect(File(Svgs.calendar).existsSync(), isTrue);
    expect(File(Svgs.cameraLight).existsSync(), isTrue);
    expect(File(Svgs.close).existsSync(), isTrue);
    expect(File(Svgs.down2).existsSync(), isTrue);
    expect(File(Svgs.eye).existsSync(), isTrue);
    expect(File(Svgs.facebook).existsSync(), isTrue);
    expect(File(Svgs.google).existsSync(), isTrue);
    expect(File(Svgs.hide).existsSync(), isTrue);
    expect(File(Svgs.home).existsSync(), isTrue);
    expect(File(Svgs.homeFilled).existsSync(), isTrue);
    expect(File(Svgs.image).existsSync(), isTrue);
    expect(File(Svgs.kebab).existsSync(), isTrue);
    expect(File(Svgs.left).existsSync(), isTrue);
    expect(File(Svgs.loader).existsSync(), isTrue);
    expect(File(Svgs.lock).existsSync(), isTrue);
    expect(File(Svgs.mail).existsSync(), isTrue);
    expect(File(Svgs.mailFilled).existsSync(), isTrue);
    expect(File(Svgs.messageCircle).existsSync(), isTrue);
    expect(File(Svgs.messageCircleFilled).existsSync(), isTrue);
    expect(File(Svgs.pause).existsSync(), isTrue);
    expect(File(Svgs.play).existsSync(), isTrue);
    expect(File(Svgs.plus).existsSync(), isTrue);
    expect(File(Svgs.search).existsSync(), isTrue);
    expect(File(Svgs.send).existsSync(), isTrue);
    expect(File(Svgs.user).existsSync(), isTrue);
    expect(File(Svgs.userFilled).existsSync(), isTrue);
    expect(File(Svgs.users).existsSync(), isTrue);
    expect(File(Svgs.usersFilled).existsSync(), isTrue);
  });
}
