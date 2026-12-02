import 'package:cartaralho/ui/marca.dart';
import 'package:cartaralho/ui/tema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('o logo se apresenta ao leitor de tela como Cartaralho',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Center(child: LogoCartaralho(tamanho: 80))),
    );
    expect(find.bySemanticsLabel('Cartaralho'), findsOneWidget);
    expect(tester.getSize(find.byType(CustomPaint).last), const Size(80, 80));
  });

  test('o pintor do logo redesenha quando muda o fundo ou a escala', () {
    const base = PintorDoLogo();
    expect(base.shouldRepaint(const PintorDoLogo()), isFalse);
    expect(base.shouldRepaint(const PintorDoLogo(fundo: Marca.papel)), isTrue);
    expect(base.shouldRepaint(const PintorDoLogo(escala: 0.6)), isTrue);
  });

  testWidgets('no papel, a tela pega as cores claras da capa', (tester) async {
    late Cores lidas;
    await tester.pumpWidget(
      MaterialApp(
        theme: tema,
        home: NoPapel(
          child: Builder(builder: (context) {
            lidas = Cores.de(context);
            return const SizedBox();
          }),
        ),
      ),
    );
    expect(lidas, same(Cores.papel));
  });

  test('no papel, o botão de ação tem contorno de tinta; na noite, não', () {
    BorderSide? contorno(ThemeData t) =>
        t.elevatedButtonTheme.style?.side?.resolve({});
    expect(contorno(temaPapel)?.color, Cores.papel.tintaNaMesa);
    expect(contorno(tema), isNull);
  });
}
