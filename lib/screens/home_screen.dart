import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game/convite.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../services/erros.dart';
import '../services/firebase_service.dart';
import 'create_room_screen.dart';
import 'join_room_screen.dart';
import '../widgets/abre_convite.dart';
import '../widgets/retoma_sala.dart';
import 'solo_screen.dart';
import 'tutorial_screen.dart';
import 'game_screen.dart';
import '../ui/icones.dart';
import '../ui/jogadores.dart';
import '../ui/marca.dart';
import '../ui/olhar.dart';
import '../ui/musica.dart';
import '../ui/tema.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// Código do link de convite (`?sala=`), aberto pelo [AbreConvite].
  final String? _convite = codigoDoConvite(Uri.base);

  @override
  void initState() {
    super.initState();
    // Fazer login anônimo automaticamente
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _signInAnonymously();
      // Na primeira visita, o tutorial abre sozinho (menos para quem chegou
      // por um convite: esse vai direto para a sala).
      if (_convite == null && await tutorialPendente() && mounted) {
        abrirTutorial(context);
      }
    });
  }

  Future<void> _signInAnonymously() async {
    int attempts = 0;
    const maxAttempts = 3;

    while (attempts < maxAttempts) {
      try {
        await FirebaseService.signInAnonymously();
        return;
      } catch (e) {
        attempts++;
        registrar('login anônimo, tentativa $attempts: $e');

        if (attempts < maxAttempts) {
          await Future.delayed(const Duration(seconds: 2));
        } else {
          registrar('login anônimo desistiu depois de $maxAttempts tentativas');
        }
      }
    }
  }

  void _abrir(Widget tela) => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NoPapel(child: tela)),
      );

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final roomId = ref.watch(roomIdProvider);
    // A sala atual fica guardada no aparelho, para voltar a ela depois de um
    // refresh (RetomaSala); sair dela apaga.
    ref.listen(roomIdProvider, (_, nova) => SalaGuardada.guardar(nova));

    // Com uma sala escolhida, a tela é a do jogo.
    if (roomId != null) {
      return const GameScreen();
    }
    // Fora da partida, sem música.
    WidgetsBinding.instance
        .addPostFrameCallback((_) => ref.read(musicaProvider).parar());

    return RetomaSala(
      ativo: _convite == null,
      child: AbreConvite(
        codigo: _convite,
        // A capa é papel: clara, como um baralho impresso. A mesa escura
        // fica para a partida.
        child: NoPapel(
          child: Builder(
            builder: (context) => _capa(context, authState),
          ),
        ),
      ),
    );
  }

  Widget _capa(BuildContext context, AsyncValue<Object?> authState) {
    final textos = Theme.of(context).textTheme;
    final cores = Cores.de(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Medidas.larguraMaxima),
            child: Padding(
              padding: const EdgeInsets.all(Medidas.margem),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () => abrirTutorial(context),
                        icon: const IconeFofo(Desenho.ajuda, tamanho: 24),
                        label: const Text('Como jogar'),
                      ),
                      const Spacer(),
                      const BotaoDeSom(),
                    ],
                  ),
                  const Spacer(),
                  const _NomeDoJogo(),
                  const SizedBox(height: 14),
                  Text(
                    'Carinhas fofas. Cartas horríveis. '
                    'Cada um joga no seu celular.',
                    textAlign: TextAlign.center,
                    style: textos.titleMedium?.copyWith(
                      color: cores.tintaSuave,
                      fontWeight: FontWeight.w500,
                      height: 1.45,
                    ),
                  ),
                  const Spacer(flex: 2),
                  if (authState.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (authState.hasError) ...[
                    Text('Erro ao conectar', style: textos.titleMedium),
                    const SizedBox(height: 12),
                    BotaoAdesivo(
                      onPressed: () => FirebaseService.signInAnonymously(),
                      child: const Text('Tentar novamente'),
                    ),
                  ] else ...[
                    BotaoAdesivo(
                      onPressed: () => _abrir(const CreateRoomScreen()),
                      child: const Text('Criar sala'),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cores.tintaNaMesa,
                        foregroundColor: cores.mesa,
                      ),
                      onPressed: () => _abrir(const JoinRoomScreen()),
                      child: const Text('Entrar na sala'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        side: BorderSide(color: cores.tintaNaMesa, width: 2),
                      ),
                      onPressed: () => _abrir(const SoloScreen()),
                      icon: const IconeFofo(Desenho.pessoa, tamanho: 22),
                      label: const Text('Jogar sozinho contra bots'),
                    ),
                  ],
                  const SizedBox(height: 22),
                  const _CarinhasDaCapa(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// O logo e o nome, no alto da capa.
class _NomeDoJogo extends StatelessWidget {
  const _NomeDoJogo();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      label: 'Cartaralho',
      excludeSemantics: true,
      child: Column(
        children: [
          const LogoCartaralho(tamanho: 120),
          const SizedBox(height: 8),
          Text(
            'Cartaralho',
            textAlign: TextAlign.center,
            style: letraDaMarca(cor: Cores.de(context).tintaNaMesa),
          ),
        ],
      ),
    );
  }
}

/// Quatro carinhas no pé da capa, olhando em volta.
class _CarinhasDaCapa extends StatelessWidget {
  const _CarinhasDaCapa();

  @override
  Widget build(BuildContext context) {
    return const ExcludeSemantics(
      child: Center(
        child: GrupoDeCarinhas(
          quantidade: 4,
          eixo: Axis.horizontal,
          passo: 48,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AvatarDeJogador(nome: 'Ana', indice: 0, tamanho: 40),
              SizedBox(width: 8),
              AvatarDeJogador(nome: 'Bia', indice: 1, tamanho: 40),
              SizedBox(width: 8),
              AvatarDeJogador(nome: 'Caio', indice: 2, tamanho: 40),
              SizedBox(width: 8),
              AvatarDeJogador(nome: 'Duda', indice: 3, tamanho: 40),
            ],
          ),
        ),
      ),
    );
  }
}

/// O botão principal com cara de adesivo: laranja, com uma sombra chapada na
/// cor da tinta, deslocada para baixo e para a direita. Ao apertar, o botão
/// desce até a sombra, como um adesivo sendo colado.
class BotaoAdesivo extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget child;

  const BotaoAdesivo({super.key, required this.onPressed, required this.child});

  @override
  State<BotaoAdesivo> createState() => _BotaoAdesivoState();
}

class _BotaoAdesivoState extends State<BotaoAdesivo> {
  static const _deslocamento = 4.0;
  bool _apertado = false;

  void _apertar(bool apertado) {
    if (_apertado != apertado) setState(() => _apertado = apertado);
  }

  @override
  Widget build(BuildContext context) {
    final cores = Cores.de(context);
    final d = _apertado ? 0.0 : _deslocamento;
    return Padding(
      padding:
          const EdgeInsets.only(right: _deslocamento, bottom: _deslocamento),
      child: Listener(
        onPointerDown: (_) => _apertar(true),
        onPointerUp: (_) => _apertar(false),
        onPointerCancel: (_) => _apertar(false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 90),
          transform: Matrix4.translationValues(
              _deslocamento - d, _deslocamento - d, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Medidas.raioBotao),
            boxShadow: [
              BoxShadow(color: cores.tintaNaMesa, offset: Offset(d, d)),
            ],
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Medidas.raioBotao),
              ),
            ),
            onPressed: widget.onPressed,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
