import 'dart:math';

import 'package:flutter/material.dart';

import 'tema.dart';

/// O logo do Cartaralho: a dupla de cartas em adesivo. A preta espia de olhos
/// brancos; a branca levanta a sobrancelha e sorri de canto, com um caninho.
/// É a fonte única da marca: o app desenha este widget e os ícones (Android e
/// web) saem dele com `flutter test tool/gerar_logo.dart`.
class LogoCartaralho extends StatelessWidget {
  final double tamanho;

  /// Fundo papel por trás das cartas. Sem ele (o padrão), as cartas ficam
  /// sobre o que estiver atrás, como na capa, que já é papel.
  final bool comFundo;

  const LogoCartaralho({super.key, this.tamanho = 112, this.comFundo = false});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Cartaralho',
      image: true,
      child: CustomPaint(
        size: Size.square(tamanho),
        painter: PintorDoLogo(fundo: comFundo ? Marca.papel : null),
      ),
    );
  }
}

/// Desenha o logo numa grade de 100 por 100, escalada para o tamanho pedido.
class PintorDoLogo extends CustomPainter {
  /// Cor do fundo; nulo deixa transparente.
  final Color? fundo;

  /// Raio do fundo na grade de 100 (23 é o do ícone; 0 enche o quadrado,
  /// para o sistema recortar do jeito dele).
  final double raioDoFundo;

  /// Tamanho das cartas em relação ao quadrado, em volta do centro. O ícone
  /// recortado em círculo (Android, web "maskable") pede as cartas menores.
  final double escala;

  const PintorDoLogo({this.fundo, this.raioDoFundo = 23, this.escala = 1});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 100, size.height / 100);
    final fundo = this.fundo;
    if (fundo != null) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(0, 0, 100, 100),
          Radius.circular(raioDoFundo),
        ),
        Paint()..color = fundo,
      );
    }
    canvas.translate(50, 50);
    canvas.scale(escala);
    // O desenho original foi feito com o centro um pouco abaixo e à direita.
    canvas.translate(-52, -51);
    _cartaPreta(canvas);
    _cartaBranca(canvas);
    canvas.restore();
  }

  void _girar(Canvas canvas, double graus) {
    canvas.translate(50, 54);
    canvas.rotate(graus * pi / 180);
    canvas.translate(-50, -54);
  }

  RRect _carta(double x, double y) => RRect.fromRectAndRadius(
      Rect.fromLTWH(x, y, 42, 58), const Radius.circular(12));

  void _cartaPreta(Canvas canvas) {
    canvas.save();
    _girar(canvas, -10);
    canvas.drawRRect(_carta(19, 23), Paint()..color = Marca.acido);
    canvas.drawRRect(_carta(15, 19), Paint()..color = Marca.tinta);
    final olho = Paint()..color = Marca.carta;
    canvas.drawCircle(const Offset(29, 44), 3.2, olho);
    canvas.drawCircle(const Offset(43, 44), 3.2, olho);
    canvas.restore();
  }

  void _cartaBranca(Canvas canvas) {
    canvas.save();
    _girar(canvas, 9);
    canvas.drawRRect(_carta(47, 24), Paint()..color = Marca.tinta);
    canvas.drawRRect(_carta(43, 20), Paint()..color = Marca.carta);
    final tinta = Paint()..color = Marca.tinta;
    canvas.drawCircle(const Offset(57, 44), 3.2, tinta);
    canvas.drawCircle(const Offset(71, 44), 3.2, tinta);
    final traco = Paint()
      ..color = Marca.tinta
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // A sobrancelha levantada.
    canvas.drawLine(const Offset(67.5, 37.6), const Offset(74.5, 36.2),
        traco..strokeWidth = 2.2);
    // O sorriso de canto.
    canvas.drawPath(
      Path()
        ..moveTo(58, 52)
        ..quadraticBezierTo(64, 56, 70, 50.6),
      traco..strokeWidth = 2.6,
    );
    // O caninho.
    final dente = Path()
      ..moveTo(65.2, 54.3)
      ..lineTo(66.5, 58.2)
      ..lineTo(68, 53.4);
    canvas.drawPath(dente, Paint()..color = Marca.carta);
    canvas.drawPath(dente, traco..strokeWidth = 1.3);
    canvas.restore();
  }

  @override
  bool shouldRepaint(PintorDoLogo antes) =>
      antes.fundo != fundo ||
      antes.raioDoFundo != raioDoFundo ||
      antes.escala != escala;
}
