# Design do Cartaralho

**Papel e tinta (Nanquim).** A capa e os menus são claros, num papel creme, como um baralho
impresso. A partida acontece numa mesa escura, como uma sala com a luz baixa no fim da festa:
as cartas brilham em cima dela. Nas duas, o laranja ácido do logo aparece só onde há uma ação
a fazer; o amarelo marca o juiz e quem ganhou. Tudo é arredondado, macio e responde ao toque.

**Fofo por fora, ácido por dentro.** A interface é redonda, gordinha e sorridente: as
carinhas dos jogadores e os ícones têm olhinhos. As cartas dizem as piores coisas. E de vez
em quando, algo na mesa olha de volta.

<p>
  <img src="imagens/inicio.png" width="200" alt="Capa em papel creme: o logo (a carta preta e a branca de sorriso de canto com um caninho), o nome Cartaralho em letra gorda, Carinhas fofas. Cartas horríveis. Cada um joga no seu celular., os botões Criar sala (laranja, com sombra de adesivo), Entrar na sala (preto) e Jogar sozinho contra bots (contornado), e quatro carinhas embaixo">
  <img src="imagens/escolha-2.png" width="200" alt="Mão do jogador numa carta Escolha 2: a frase aparece montada na carta preta com as respostas em vermelho; embaixo, a mão em leque com duas cartas escolhidas, numeradas 1 e 2, e o botão Enviar cartas">
  <img src="imagens/resultado.png" width="200" alt="Resultado da rodada: a frase vencedora numa carta amarela com o nome de quem enviou, a outra numa carta branca, e confete caindo">
</p>

## Logo

<img src="marca/logo-dupla.png" width="96" alt="Logo do Cartaralho: sobre papel creme, uma carta preta de olhos brancos com sombra laranja e, na frente, uma carta branca de sobrancelha levantada e sorriso de canto com um caninho">

**A dupla em adesivo.** A carta preta espia de olhos brancos; a branca, na frente, levanta a
sobrancelha e sorri de canto, com um caninho: o "fofo por fora, ácido por dentro" num desenho
só. As cartas são gordinhas, sem contorno, com sombra chapada (laranja na preta, tinta na
branca), como figurinha. Foi escolhido no canva de identidade, entre seis ideias de ícone,
seis fundos, seis desenhos de carta e seis rostos.

O logo é desenhado pelo próprio jogo: `LogoCartaralho` e `PintorDoLogo`, em
[`lib/ui/marca.dart`](../lib/ui/marca.dart), numa grade de 100 por 100. É a fonte única: os
PNGs em `marca/` saem dele com `flutter test tool/gerar_logo.dart` (`logo-dupla.png` para
mostrar, `icone-dupla.png` cheio para o sistema recortar e `icone-dupla-frente.png`, a frente
do ícone adaptativo do Android), e os ícones do app (web e Android) saem dos PNGs com
`dart run flutter_launcher_icons`, configurado no `pubspec.yaml`. Mexeu no logo, rode os dois.
Os logos antigos (`logo-carta-escura.png` e as duas propostas) ficam em `marca/` como
registro.

## Princípios

- **A carta é a estrela.** A mesa escura some e as cartas aparecem. Texto longo vai numa
  carta; na mesa ficam só títulos curtos, avisos e o placar.
- **Laranja é ação.** O botão que faz o jogo andar, a carta escolhida e a resposta montada
  na frase. Se algo é laranja, dá para tocar ou foi você que escolheu.
- **Amarelo quer dizer "é você" ou "ganhou".** O juiz da rodada e a carta vencedora.
- **Sempre dá para saber de quem é a vez.** Um aviso curto embaixo do placar diz quem julga
  e o que fazer agora.
- **A frase pronta antes de enviar.** Enquanto o jogador escolhe, a resposta aparece em
  laranja dentro da carta preta.
- **Tudo tem carinha, menos a carta.** Ícones e avatares sorriem; o texto da carta preta e
  das brancas continua seco e afiado. O fofo nunca entra na frase.
- **O creepy é raro.** Três sustos pequenos, em momentos certos (abaixo). Nunca no meio da
  jogada, nunca escondendo um botão.
- **Movimento mostra o que mudou.** A carta escolhida sobe; as cartas novas entram na mão uma
  a uma; as respostas viram para o juiz; a fase nova entra com um fade curto; quem ganha leva
  confete; o botão encolhe um pouco ao ser apertado. Nada se mexe sem motivo, e com "reduzir
  movimento" ligado no sistema tudo aparece direto.

## Cores

Em [`lib/ui/tema.dart`](../lib/ui/tema.dart), na extensão `Cores`, em duas folhas:
`Cores.noite` (a partida, o tutorial) e `Cores.papel` (a capa e os menus antes da partida:
criar sala, entrar na sala, jogar sozinho). A tela vai para o papel dentro de `NoPapel`, que
troca o tema. Widget nenhum usa cor em hexadecimal: pede `Cores.de(context)`. As cores fixas
da marca, que o logo usa, ficam em `Marca` (papel `#F5EFE6`, tinta `#16101C`, ácido
`#F05A1A`).

| token | noite | papel | uso |
|---|---|---|---|
| `mesa` | `#18141D` | `#F5EFE6` | fundo da tela |
| `superficie` | `#2A2430` | `#FFFFFF` | um degrau acima: painéis, avisos, campos, botão secundário |
| `tintaNaMesa` | `#F5EFE6` | `#16101C` | texto e ícones sobre a mesa |
| `tintaSuave` | `#B9AFC4` | `#4F4757` | texto de apoio: legendas, dicas, nomes no placar |
| `carta` | `#FFFFFF` | `#FFFFFF` | carta branca |
| `tintaNaCarta` | `#16101C` | `#16101C` | texto da carta branca |
| `cartaPreta` | `#000000` | `#000000` | carta preta |
| `tintaNaCartaPreta` | `#FFFFFF` | `#FFFFFF` | texto da carta preta |
| `acao` | `#F05A1A` | `#F05A1A` | botão principal, carta escolhida, resposta na frase (o laranja do logo) |
| `tintaNaAcao` | `#16101C` | `#16101C` | texto no botão principal (o laranja pede texto escuro) |
| `destaque` | `#FFC23A` | `#16101C` | juiz da rodada, carta vencedora, foco do teclado |
| `tintaNoDestaque` | `#2B1A00` | `#F5EFE6` | texto sobre o destaque |

No papel, o botão principal ganha contorno de tinta (o laranja sozinho não chega a 3:1 sobre
o creme) e, na capa, uma sombra chapada de adesivo (`BotaoAdesivo`), que desce ao apertar.

Cada jogador tem uma cor fixa no avatar, pela posição na sala (`coresDeJogador`): oito tons
que aparecem bem na mesa escura e não se confundem com o laranja da ação nem com o amarelo
do juiz. [`test/ui/contraste_test.dart`](../test/ui/contraste_test.dart) confere, nas duas
folhas, que todo par de texto passa de 4,5:1 (WCAG AA), que bordas e foco passam de 3:1 e que
os traços de cada carinha se leem sobre a cor do avatar. Foi esse teste que escureceu o laranja
do canva (`#FF6A2B`, 2,9:1 como contorno da carta escolhida sobre a carta branca) para
`#F05A1A`, e que antes trocou o vermelho claro da primeira proposta (`#E5484D`).

Medidas em `Medidas`: espaço de 8, margem de 20, raio de carta 16, de painel 22 e de botão
18, largura máxima do conteúdo 560.

## Dicas da primeira partida

[`lib/ui/dicas.dart`](../lib/ui/dicas.dart): `BalaoDeDica`, um balão amarelo (a cor de "é
você") com uma setinha para o que ele aponta e o "Entendi" para fechar; pula de leve, menos
com "reduzir movimento". Três dicas, cada uma uma vez por aparelho (`shared_preferences`):

| dica | onde | some quando |
|---|---|---|
| mão | acima da mão, antes de escolher | toca numa carta |
| enviar | acima do botão, com a carta escolhida | envia |
| juiz | acima das frases, na hora de julgar | toca numa frase |

O balão entra no fluxo da tela (não cobre carta nem botão) e é lido pelo leitor de tela.

## Ícones

[`lib/ui/icones.dart`](../lib/ui/icones.dart): `IconeFofo(Desenho.xxx)` desenha os ícones
do jogo no traço das carinhas (grosso, ponta redonda) e funciona onde caberia um `Icon`:
sem cor, pega a do `IconTheme`. Nada de `Icons.xxx` do Material em tela nova.

| desenho | onde | o detalhe |
|---|---|---|
| `ajuda` | "Como jogar" e "?" | um balão que sorri |
| `som`, `mudo` | botão de som | o alto-falante tem cara; mudo, ele dorme |
| `sair` | sair da sala | alguém espia pela fresta da porta, com olhos amarelos |
| `trocar` | trocar mão | duas cartas girando |
| `juiz` | aviso e selo do juiz | o martelo tem olhinhos |
| `dado` | sortear outra carinha | um dado sorrindo |
| `convite`, `copiar` | sala de espera | envelope com coração; a folha copiada também olha |
| `coroa` | fim de jogo | derrete: `gotejo` vai de 0 a 1 |
| `pessoa`, `chave` | campos de nome e código | uma carinha; a chave tem um olho |

## Tipografia

**Figtree**, pelo pacote `google_fonts`: arredondada e amigável. 800 nos títulos e no texto
das cartas, 700 nos botões, 400 a 600 no resto. O nome do jogo vai em **Dela Gothic One**
(`letraDaMarca`), gorda e expressiva, só no nome e em títulos grandes. Os rótulos de botão vão em frase
normal ("Criar sala", "Enviar carta"), nunca em Caixa De Título.

## Componentes

[`lib/ui/cartas.dart`](../lib/ui/cartas.dart):

- `CartaPreta`: a frase da rodada, com a faixa laranja no topo. Recebe `respostas`, que
  aparecem em laranja no lugar das lacunas; a carta que pede mais de uma branca mostra
  "Escolha 2".
- `CartaBranca`: carta da mão (proporção de baralho; sobe e ganha contorno laranja quando
  escolhida; mostra a ordem quando a preta pede mais de uma) ou carta larga com a frase
  inteira (mesa, juiz, resultado; com o nome de quem enviou e em amarelo quando venceu).
  A carta em branco aparece com o convite "carta em branco: toque para escrever", apagado e
  em itálico; ao tocar, um diálogo pede a resposta, que entra na frase como qualquer carta.
  Quando uma palavra não cabe na linha (como "guarda-chuvinha" na carta estreita), a letra
  encolhe até ela caber inteira (`TextoQueCabe`), em vez de quebrar no meio.
  Inclina em 3D seguindo o mouse (no celular, o dedo enquanto está em cima): bem na mão, de
  leve nas largas. Ao enviar, as escolhidas voam em arco até a carta preta, girando,
  encolhendo e sumindo (`voarCartas`, numa camada por cima de tudo).
  Funciona pelo toque, pelo mouse e pelo teclado (Tab, Enter ou Espaço), com contorno
  amarelo de foco.
- `MaoEmLeque`: a mão numa faixa horizontal que se arrasta para os lados, com as cartas
  levemente inclinadas.

[`lib/ui/jogadores.dart`](../lib/ui/jogadores.dart):

- `AvatarDeJogador`: a carinha do jogador num círculo da cor dele; o juiz ganha anel
  amarelo e martelo.

[`lib/ui/carinhas.dart`](../lib/ui/carinhas.dart): cada jogador tem uma carinha, desenhada
pelo próprio jogo, sem imagem nem biblioteca. São oito olhos (pontos, sono, feliz, vesgo,
arregalados, piscando, apaixonado, malandro), oito bocas (sorriso, risada, susto, língua de
fora, reta, enjoada, dentuça, de lado), oito enfeites (nada, óculos escuros, boné, chapéu de
festa, bigode, fone, topete, gravata-borboleta) e bochechas ou não: 1.024 carinhas. Os
traços vão na tinta do jogador, e só a língua e as bochechas pegam o laranja da ação. A carinha sai
do id do jogador e de quantas vezes ele pediu outra (`Player.avatar`), então é a mesma em
todos os aparelhos; na sala de espera, tocar na própria carinha ou em "Sortear outra
carinha" troca, com um pulinho. Chapéu, topete, fone e aba do boné saem do círculo, e quem
mostra o avatar deixa espaço em cima.
- `AvisoDaVez`: a pílula de "Juiz da rodada: Ana" ou "Sua vez de julgar".

**Carinhas vivas** ([`lib/ui/olhar.dart`](../lib/ui/olhar.dart)): todo avatar flutua num
ritmo que sai da semente (cada um no seu), pisca de vez em quando e olha para o ponteiro, que
`RastreadorDeOlhar`, em volta do app, anota (o mouse no computador, o último toque no
celular). Dentro de um `GrupoDeCarinhas` (placar, sala de espera, capa), de 18 a 35 segundos
uma carinha vai até a vizinha, dá um cascudo e volta; a vizinha é empurrada, balança e fica
tonta (olhos em X e uma estrelinha). Na sala de espera, o cascudo não atravessa a quebra de
linha. Com "reduzir movimento", tudo fica parado.

**Reações rápidas** ([`reacoes_widget.dart`](../lib/widgets/reacoes_widget.dart)): tocar na
própria carinha no placar abre, embaixo, cinco reações desenhadas no traço dos ícones:
risada (amarela), choro, caveira ("Morri"), coração (laranja) e chocado. A escolhida sobe da
carinha e some em 1,8 s, na tela de todo mundo. Só a reação nova sobe; a que já estava quando
a tela abriu, não.

**Tirar da sala**: para o anfitrião, tocar na carinha de outro jogador no placar pergunta
"Tirar Caio da sala?". É para quando alguém sumiu e a rodada travou esperando.

**Carinhas que reagem** (`Humor`, calculado por `humorNoPlacar` no placar):

| fase | quem | carinha |
|---|---|---|
| escolhendo | quem ainda não enviou | balão de "…" e olhos para o lado, pensando |
| escolhendo, juiz decidindo | quem já enviou | uma cartinha branca na mão |
| escolhendo, juiz decidindo | o juiz | olhos para cima |
| juiz decidindo há mais de 20 s | os outros | treme e solta um "!" amarelo |
| resultado, fim | quem ganhou | pulinhos |

Quem lidera sozinho a partida (`liderDaSala`) usa a coroa derretendo em cima da cabeça.

[`lib/ui/animacoes.dart`](../lib/ui/animacoes.dart):

- `Entrada`: a carta sobe e aparece, uma vez, na primeira vez que é montada (uma `key` por
  carta faz só as novas animarem).
- `Virada`: a carta começa de costas (verso preto com borda da cor da mesa) e vira.
- `Confete`: papéis amarelos, brancos e laranja caindo por cima da tela, sem capturar
  toque.
- `movimentoReduzido(context)`: verdadeiro quando o sistema pede menos movimento; os três
  componentes já respeitam.

## Telas

| tela | o que tem |
|---|---|
| Capa (no papel) | "Como jogar" e som em cima; o logo e o nome em Dela Gothic One; "Carinhas fofas. Cartas horríveis."; "Criar sala" (adesivo laranja), "Entrar na sala" (tinta) e "Jogar sozinho contra bots" (contornado); quatro carinhas no pé, olhando em volta |
| Jogar sozinho ([`solo_screen.dart`](../lib/screens/solo_screen.dart)) | os sete bots com carinha e nome, para conhecer a mesa; nome, quantos bots (2 a 4), pontos e os baralhos (a mesma lista de "Criar sala"); "Começar" abre a partida já com você de juiz, e o título vira "Jogo solo" |
| Tutorial ([`tutorial_screen.dart`](../lib/screens/tutorial_screen.dart)) | três telas (chame a galera, complete a frase, o juiz escolhe) com as cartas de verdade num exemplo; abre sozinho na primeira visita e pelo "Como jogar" ou pelo "?" |
| Sala de espera | código num painel com "Copiar convite" e copiar código; "Chama a galera" e quantas pessoas faltam ("a mesa já está com fome"); a carinha e o nome de quem entrou, "Sortear outra carinha" e os lugares vazios com olhinhos no escuro; o botão diz quantos faltam |
| Jogo | placar de avatares; aviso de quem é a vez; carta preta com a frase montada; mão em leque e botão fixo embaixo |
| Juiz e mesa | as frases viram uma a uma; o juiz toca e confirma |
| Resultado | a frase vencedora em amarelo, com confete, e o que cada um jogou; no fim de jogo, a coroa que derrete |

<img src="imagens/tutorial.png" width="200" alt="Tutorial, segunda tela: carta preta com a frase montada e três cartas brancas em leque, a do meio escolhida; embaixo, Complete a frase e o botão Próximo">
<img src="imagens/sala-de-espera.png" width="200" alt="Sala de espera: Chama a galera, Falta 1 pessoa. A mesa já está com fome.; o código num painel com Copiar convite; as carinhas de Você e Bia e um lugar vazio escuro com dois olhinhos amarelos; Sortear outra carinha">
<img src="imagens/solo.png" width="200" alt="Jogar sozinho: o texto sobre o gosto de cada bot, as carinhas dos sete bots com nome (Tia do Zap, Coach Quântico, Tio do Pavê, Estagiário, Crush, DJ do Rolê, Zé do Bar), o campo Seu nome, Bots na mesa 2, 3 ou 4, Pontos para vencer e o botão Começar">

No celular, quando o topo (placar, aviso, carta preta, dica) não deixa espaço, a área da
jogada fica com 400 px e a tela inteira rola (`ColunaQueRola`): o botão de enviar ou de
escolher o vencedor nunca some. Com espaço sobrando, nada rola.

Em tela larga (900 px ou mais) o jogo vira duas colunas. À esquerda, numa coluna de 420 px
que rola: o placar em lista (uma linha por jogador, com o nome inteiro e os pontos), o aviso
de quem é a vez e a carta preta com letra maior (27 em vez de 21). À direita, a jogada; a mão
usa cartas de 168 px quando tem 640 px ou mais de largura.

## Momentos creepy

Em [`lib/ui/assombro.dart`](../lib/ui/assombro.dart), com a hora vinda de `agora()` para os
testes fixarem.

- **Madrugada** (das 3h às 4h59, `ehMadrugada`): as carinhas desbotam e ficam de olhos
  fundos, cada uma olhando um pouco para um lado; a carta preta ganha o rodapé "ainda
  acordado?". A carinha desbotada ainda passa de 3:1 com os traços (teste de contraste).
- **A lacuna espera**: quem ainda não enviou e passa de `esperaDaLacuna` (40 s) olhando a
  carta vê a primeira lacuna vazia abrir um olho de pupila vermelha, que olha de um lado
  para o outro. Fecha quando a carta é enviada ou a rodada muda; com a lacuna preenchida
  não há onde abrir.
- **A coroa derrete**: no fim de jogo a coroa sorri e pinga devagar. Quem venceu lê "Você
  venceu. Que orgulho."; os outros, "Bia venceu. Que pena."
- **O lugar vazio** da sala de espera é um buraco escuro com dois olhinhos amarelos que
  piscam de vez em quando.

Com "reduzir movimento", o olho já vem aberto e parado, a coroa já vem derretida e os
olhinhos não piscam.

<p>
  <img src="imagens/madrugada.png" width="200" alt="Jogo às 3h30: as carinhas do placar desbotadas e de olhos fundos; a carta preta com o rodapé ainda acordado? em itálico">
  <img src="imagens/lacuna.png" width="200" alt="Carta preta 'No grupo da família, o assunto da semana é' com um olho de pupila vermelha aberto no lugar da lacuna">
  <img src="imagens/fim.png" width="200" alt="Fim de jogo: coroa amarela derretendo ao lado de Você venceu. Que orgulho., 3 pontos, e a frase vencedora numa carta amarela">
</p>

## Som

Cinco efeitos curtos, em `assets/sons/`, gerados por [`tool/gerar_sons.mjs`](../tool/gerar_sons.mjs)
(síntese própria: nenhum arquivo de terceiros, nenhuma licença a conferir):

| som | quando | como soa |
|---|---|---|
| `distribuir` | cartas novas na mão | quatro estalos de carta |
| `enviar` | o jogador enviou | um sopro e um estalo |
| `virar` | as respostas viram para o juiz | dois estalos |
| `rodada` | saiu o resultado da rodada | três notas subindo (dó, mi, sol) |
| `vitoria` | alguém venceu o jogo | fanfarra curta terminando num acorde |

Cada som tem um volume combinado (média da parte que soa): os que tocam toda hora são mais
discretos, a vitória é a mais alta. O pico nunca passa de -1 dBFS e todo som começa e termina
no zero, para não estalar. `node tool/medir_sons.mjs` mede, e
[`test/ui/sons_arquivos_test.dart`](../test/ui/sons_arquivos_test.dart) confere.

| som | volume |
|---|---|
| `distribuir`, `enviar`, `virar` | -16 dBFS |
| `rodada` | -14 dBFS |
| `vitoria` | -11 dBFS |

**Música de fundo** ([`lib/ui/musica.dart`](../lib/ui/musica.dart)): três loops em
`assets/musicas/`, gerados por [`tool/gerar_musicas.mjs`](../tool/gerar_musicas.mjs) (síntese
própria, sem licença a conferir), bem abaixo dos efeitos (-24 a -26 dBFS):

| faixa | quando | como soa |
|---|---|---|
| `escolha` | sala de espera, escolhendo, resultado | lo-fi fofinho em dó maior: piano elétrico, baixo, caixinha de música, bumbo e chocalho, 84 bpm |
| `juiz` | o juiz decidindo | lá menor, mais tenso, com tique-taque de relógio, 96 bpm |
| `madrugada` | todas as fases, das 3h às 5h | a `escolha` mais lenta, meio tom abaixo e desafinando devagar |

No fim de jogo a música para e fica só a fanfarra. O botão de som abre o painel com
"Efeitos", "Música de fundo" e "Volume da música" (começa em 35%); tudo fica guardado no
aparelho.

O botão de som fica na capa e na barra de cima da tela de jogo; a escolha é lembrada entre
partidas (`shared_preferences`, localStorage na web). Na web o navegador só deixa tocar
depois do primeiro toque na página, e todo som vem depois de "Criar sala" ou "Entrar na
sala". Se o navegador recusar, o jogo segue em silêncio. No celular, escolher e enviar
carta também vibram de leve.

## Decisões

- **Por que a mesa é escura.** As cartas são brancas e pretas; numa mesa escura elas são o
  que mais aparece. A mesa vermelha das versões 0.4 e 0.5 cansava a vista e deixava o amarelo
  do juiz berrante.
- **Por que a capa é papel.** Na capa e nos menus não há cartas para fazer brilhar; o papel
  creme deixa o jogo com cara de baralho impresso, destaca o logo e separa o "antes" (montar a
  sala) da partida. A segunda paleta custou uma revisão de contraste, que o teste faz nas duas.
- **Por que laranja, não vermelho nem rosa.** No canva de identidade, o rosa chiclete ficou
  estridente e o vermelho pesado; o laranja ácido combina com o papel e com a tinta e ainda
  chama para a ação.
- **Por que não preto e branco com Helvetica.** É o visual de outro jogo de cartas muito
  conhecido; o Cartaralho precisa ser reconhecido como ele mesmo.
- **A mão em leque, não em grade.** Na grade cada carta ocupava meia tela e era quase toda
  espaço vazio; no leque cabem mais cartas, o polegar arrasta, e a carta preta continua à
  vista em cima.
- **Brancas em minúscula.** O texto da carta branca vai para o meio da frase; o jogo põe a
  maiúscula quando ela abre a frase (`fraseCompleta`).
