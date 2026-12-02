// Gera os PNGs do logo em docs/marca/ a partir do PintorDoLogo
// (lib/ui/marca.dart), a fonte única da marca. Roda pelo flutter test, que já
// sabe desenhar sem abrir janela:
//
//   flutter test tool/gerar_logo.dart
//   dart run flutter_launcher_icons
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cartaralho/ui/marca.dart';
import 'package:cartaralho/ui/tema.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('gera os PNGs do logo', (tester) async {
    await tester.runAsync(() async {
      // Para mostrar (README, docs): cantos arredondados, como num celular.
      await _salvar(
          'docs/marca/logo-dupla.png', const PintorDoLogo(fundo: Marca.papel));
      // O ícone do app: o quadrado cheio, que o sistema recorta do jeito
      // dele. As cartas encolhem um pouco para caber no recorte redondo.
      await _salvar(
        'docs/marca/icone-dupla.png',
        const PintorDoLogo(fundo: Marca.papel, raioDoFundo: 0, escala: 0.82),
      );
      // A frente do ícone adaptativo do Android: só as cartas, dentro da
      // zona segura (66 de 108).
      await _salvar(
          'docs/marca/icone-dupla-frente.png', const PintorDoLogo(escala: 0.6));
    });
  });
}

Future<void> _salvar(String caminho, PintorDoLogo pintor) async {
  const lado = 1024;
  final gravador = ui.PictureRecorder();
  pintor.paint(Canvas(gravador), const Size.square(1024));
  final imagem = await gravador.endRecording().toImage(lado, lado);
  final bytes = await imagem.toByteData(format: ui.ImageByteFormat.png);
  File(caminho).writeAsBytesSync(bytes!.buffer.asUint8List());
}
