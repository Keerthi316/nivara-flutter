import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nivara_flutter/app/app.dart';
import 'package:nivara_flutter/shared/demo.dart';

import 'dart:ui' as ui;

void main() {
  testWidgets('render phone previews', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    await t.runAsync(() async {
      for (final font in [
        'SourceSans3',
        'PlayfairDisplay',
        'NotoSansTelugu',
        'MaterialIcons',
      ]) {
        final loader = FontLoader(font)
          ..addFont(
            rootBundle.load(
              font == 'MaterialIcons'
                  ? 'fonts/MaterialIcons-Regular.otf'
                  : 'assets/$font.ttf',
            ),
          );
        await loader.load();
      }
    });
    final box = ProviderContainer();
    final key = GlobalKey();
    await t.pumpWidget(
      RepaintBoundary(
        key: key,
        child: UncontrolledProviderScope(container: box, child: const Nivara()),
      ),
    );
    await t.pumpAndSettle();
    await t.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/family.png'),
        t.element(find.byType(Welcome)),
      );
    });
    for (final x in ['welcome', 'home', 'book', 'care', 'telugu']) {
      if (x != 'welcome') {
        box.read(demo).caregiver = x == 'care';
        if (x == 'telugu') {
          box.read(demo).language = 'te';
        }
        box.read(demo).change();
        box.read(routerProvider).go(x == 'book' ? '/hub/1' : '/hub/0');
      }
      await t.pumpAndSettle();
      await t.runAsync(() async {
        final layer =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await layer.toImage();
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        Directory('previews').createSync();
        File('previews/$x.png').writeAsBytesSync(data!.buffer.asUint8List());
        image.dispose();
      });
    }
    await t.pumpWidget(const SizedBox());
    box.dispose();
  });
}
