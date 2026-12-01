# DESIGN — StarCop's Raid

Jogo para celular em **paisagem**, controlado por toque e gestos, sem
controles na tela. Tudo usa a paleta do **Picotron**, a mesma das artes.

## Ambientação e termos

A jogadora é uma policial espacial em missões. A primeira missão é contra
uma organização criminosa: os capangas são os inimigos das lutas normais e o
Tanque de Guerra é o chefe.

Nos textos do jogo:
- **carta**, nunca "chip" (no código as classes continuam `ChipDef`,
  `ChipCard`, `Chips`);
- **Energia** (`EN` no HUD), nunca "RAM";
- **Créditos** (`C` nos preços), com o ícone `chips/cred.png`.

Não existe parceiro: a policial luta sozinha.

O jogo está em português, inglês e espanhol: nenhum texto fica escrito
no código, todos saem dos ARB em `lib/l10n` (veja `lib/l10n/README.md`).
Em inglês: carta → card, Energia → Energy, Créditos → Credits. Em
espanhol: deck → mazo, run → partida, relíquia → reliquia.

## Sistema de interface

Não escreva cores, tamanhos ou estilos de botão direto nos widgets: use um
token ou um componente; se faltar, crie um. Tudo sai de dois lugares:

**Tokens** — `lib/ui/theme.dart` exporta `lib/ui/theme/`:

| Arquivo | O quê |
| --- | --- |
| `palette.dart` | `Pico` (as 32 cores) e `AppColors` (o que cada cor significa: `surface`, `frame`, `text`, `textMuted`, `highlight`, `focus`, `danger`, `caution`, `warning`, `success`...), `rarityColor`, `familyColor`, `chipTypeColor`, `bossColor` |
| `typography.dart` | `GbText.small/body/title` e os tons `muted`, `disabled`, `highlight`; `pixelOutline` (contorno do texto sobre arte) |
| `metrics.dart` | `virtualScreen`, espaçamentos `Space` (1–12), linhas `Stroke`, cantos `Bevel`, paddings `Insets`, opacidades `Fade`, durações `Motion` |
| `decorations.dart` | `petWindow`, `petWindowFramed`, `petWindowSelected`, `insetBox`, `outline`, `petShape` |
| `button_style.dart` | `petButtonStyle`: o único visual de botão |

Use `Pico` direto só para cores de arte (faixas do jack-in, linhas do mapa).

**Componentes** — `lib/ui/components/components.dart`:

| Componente | Uso |
| --- | --- |
| `PetButton` / `PetButton.custom` | todo botão. `variant`: `standard`, `danger` (texto coral: abandonar, pular), `tile` (opção de lista: espólios, eventos). `size`: `regular`, `small` (abas, filtros), `compact` (`-`/`+`), `icon`. `selected` = opção atual (moldura e texto amarelos); `active` = aba mostrada (preenchida). Já dá o retorno de toque (`withTap`) |
| `PetIconButton` | ícone 22×20 nos cantos (pausa, deck, legenda); fora do foco do teclado |
| `PetWindow` | janela PET com a barra "> TÍTULO" (o título é posto em maiúsculas com o "> ") |
| `PetMenu` | janela PET com botões empilhados da mesma largura (menu, pausa, descanso, idioma) |
| `PetDialog` | confirmação sobre a tela, moldura e barra em `accent`; a primeira ação é a segura e tem o foco |
| `InsetBox` | caixa preta com linha cinza para arte ou texto longo (evento, detalhe do Compêndio, espólios) |
| `ScreenPanel`, `ScreenTitle`, `ScreenBanner`, `Scanlines`, `Scrim` | estrutura de tela: painel com título, barra de título, faixa (evento, fim de run), fundo com scanlines, fundo escurecido |
| `PetProgressBar` | barras (HP, carga, XP, carregamento) |
| `SelectionFrame`, `PetPad`, `Silhouette`, `PetBadge`, `FittedSprite`, `SpriteTile`, `InfoCard` | seleção amarela sobre uma carta, relíquia numa janelinha PET, silhueta do bloqueado, selo ("ATO 1", "VOCÊ", "x3"), sprite encaixado, ícone em quadrado, cartão do item segurado no mapa |

Cada tela fica no seu arquivo em `lib/ui/overlays/` (menu, recompensas,
descanso, loja, evento, fim de run, pausa, mapa, HUD, Compêndio, manual).

## Layout

- Só paisagem. O `GameWidget` ocupa a tela inteira dentro de uma `SafeArea`,
  sobre fundo preto. A tela virtual é centralizada e as sobras ficam pretas.
- `SafeArea` vale só em volta do `GameWidget`, nunca dentro da tela virtual.

## Tela virtual

- Todos os overlays são desenhados no mesmo espaço virtual de **384×192**
  (`virtualScreen`, 2:1), o mesmo da câmera do Flame, para o HUD ficar
  alinhado com a grade.
- Evento (como no Slay the Spire): título numa faixa em cima, imagem
  quadrada à esquerda (placeholder até ter arte), texto à direita e as
  opções embaixo dele: `[rótulo]`, o ganho em verde e o custo em coral.
- Loja (como no Slay the Spire): 5 cartas em cima e o serviço de remoção à
  direita; embaixo, Sair, 3 relíquias (só o ícone), uma caixa com a
  descrição do item selecionado e Comprar (Remover, no serviço). Tocar só
  seleciona (borda amarela); Comprar compra. Sem Créditos bastantes, o
  botão fica desabilitado e a caixa diz "Faltam N C" em `Pico.coral`.
  Visual PET: título "LOJA" na barra `Pico.royal`, Créditos numa janela
  PET, o serviço de remoção e cada relíquia em janelas PET (selecionado:
  moldura `Pico.yellow`) e a caixa de descrição como janela PET com o
  nome do item na barra. A remoção custa 75 C, mais 25 C por remoção já
  feita na run.
- Seleção de deck: nome do deck na barra `Pico.royal`, a lista de cartas
  numa janela PET ("> DECK · N CARTAS") e os botões de deck no estilo PET,
  com moldura `Pico.yellow` no deck mostrado. Um deck bloqueado aparece
  com o botão a 35% de opacidade; mostrado, ele exibe as cartas, mas a
  linha da descrição dá a comenda que o libera e o progresso, em
  `Pico.coral`, e "Começar" fica desabilitado. O deck de teste só
  aparece em build de debug. Depois da primeira missão cumprida, ao lado
  de "Começar" fica o seletor "- AMEAÇA N +" (`Pico.orange` acima de 0),
  que abre no nível mais alto liberado; a linha abaixo da descrição diz o
  que o nível escolhido acrescenta.
- Espólios: o título conta os restantes ("Espólios · 2 restantes"); o que
  já foi pego fica na lista, riscado e apagado, com "PEGO". "Pular
  restantes" com espólios sobrando pede confirmação, listando o que se
  perde, com o foco em "Voltar".
- Configurações (do menu ou da pausa), tudo numa tela só: título na
  barra `Pico.royal` e duas janelas PET lado a lado. "> SOM": Música e
  Efeitos com `-`, uma barra de 10 células (`Pico.blue`; tocar numa célula
  põe o volume nela) e `+`, e Áudio Ligado/Mudo (mudo: barras em
  `Pico.darkGray`). "> IDIOMA": um botão por idioma. A opção atual de cada
  escolha tem moldura e texto `Pico.yellow`. "Voltar" embaixo, à direita.
- Fim de run: faixa com o resultado (MISSÃO CUMPRIDA `Pico.green`, FALHOU
  `Pico.red`, ABANDONADA `Pico.orange`), o relatório (ato e andar,
  batalhas vencidas, inimigos derrotados, Créditos ganhos, relíquias,
  carta mais usada) e o deck final, em janelas PET; Nova run e Menu.
  Abaixo da faixa, a carreira: patente, uma barra `Pico.blue` que enche
  do XP de antes até o de agora (sem animação com "reduzir movimento"),
  o XP ganho em `Pico.yellow` e quanto falta para a próxima patente. Se
  a run alcançou uma patente, uma terceira janela "NOVA PATENTE: X"
  mostra as cartas e relíquias liberadas, com moldura `Pico.yellow`.
- Os overlays usam `VirtualScreen`, que os escala com `FittedBox`.
- Dentro da tela, os tamanhos são px virtuais, não dp.
- A escala de fonte do sistema é ignorada dentro da tela
  (`TextScaler.noScaling`), para o layout não quebrar.
- A grade da batalha fica em (72, 40), centralizada, com 240×96 px.
- A coluna à esquerda da grade (x 2–66) tem duas janelas PET (`petWindow`:
  fundo `Pico.midnight`, borda `Pico.royal`, dois cantos cortados). Um
  slot com a carta selecionada por inteiro foi testado no meio e tirado:
  no celular a carta é usada no toque, então o slot pouco ajudava.
  - em cima, o status: HP grande, Energia embaixo e o gauge com o rótulo
    "CARGA"; cheio, ele pisca amarelo e branco. Ao tomar dano, o HP treme
    em vermelho, a borda fica vermelha (`petAlert`) e o HP perdido sobe
    sobre a janela ("-30") por 1 s. Abaixo de 1/4 do HP máximo, o número
    pisca vermelho e a borda da tela pulsa vermelha;
  - embaixo, as pilhas de compra e descarte; quando a próxima mão vai
    embaralhar o descarte, diz "Embaralha na próxima mão".
- Com a mão vazia, o lugar dela mostra "MÃO VAZIA · nova mão quando a
  CARGA encher", em amarelo.
- A corrente fica numa linha acima da grade
  (y 3), longe dos sprites; enquanto a batalha espera a jogadora, a mesma
  linha mostra "AGUARDANDO · mova ou use uma carta" em `Pico.yellow`.
- À direita da grade, abaixo dos ícones, cada inimigo tem nome, tipo
  (Máquina, Orgânico, Etéreo, em `Pico.lightGray`) e barra de vida
  (vermelha, borda branca); nomes repetidos são numerados ("Prisma 2").
- Um Etéreo em fase (balas e golpes o atravessam) é desenhado com metade
  da opacidade.
  O HP não aparece mais sobre os inimigos, só sobre os obstáculos.
- A mão fica numa linha embaixo, encostada à direita. Os ícones de deck e
  pausa ficam no canto superior direito.
- O mapa ocupa a largura toda e é mais alto que a tela: 28 px por andar, nós
  de 20 px. Ele abre rolado até o andar que pode ser escolhido, e o resto se
  vê arrastando (o mouse também arrasta). Nos nós que podem ser escolhidos
  só a borda pisca (amarelo e branco); o nó atual tem borda branca e os
  outros ficam a 45% de opacidade. O caminho já feito é uma linha sólida
  `Pico.blue`; do nó atual aos escolhíveis, sólida `Pico.yellow`; o resto,
  tracejado branco. A policial fica à direita do nó atual, com a
  etiqueta "VOCÊ". O cabeçalho, uma janela PET (selo do ato em
  `Pico.orange`, barra de HP, deck, créditos, relíquias), fica fixo em
  cima. O botão "?", ao lado da pausa, abre a legenda dos nós; segurar
  um nó mostra o que ele é e o que dá.

## Cor

Use só as 32 cores de `Pico`, a paleta do Picotron (as 16 do PICO-8 mais
16 próprias), inclusive no que o Flame desenha:
- Fundo dos menus: `Pico.darkBlue` com scanlines (`Scanlines`: uma linha
  `Pico.midnight` a 35% a cada 2 px). O fim de run usa `Pico.midnight`.
- Títulos de tela (`ScreenTitle`) ficam numa barra `Pico.royal`, em maiúsculas.
- O menu principal põe as opções numa janela PET ("> MENU") e a policial
  (3×) à esquerda, sobre uma plataforma `Pico.royal`.
- O mapa tem fundo preto com uma grade `Pico.royal` a 35% a cada 16 px;
  os nós têm fundo preto para a grade não cruzar o ícone.
- Jack-in: ao entrar numa batalha, 12 faixas em duas cores cobrem a tela
  com a palavra no meio (0,36 s) e recuam para lados alternados em 8
  passos (0,54 s). Batalha: `Pico.blue`/`Pico.royal`, "JACK IN"; elite:
  `Pico.orange`/`Pico.pumpkin`, "ELITE"; chefe: `Pico.red`/`Pico.burgundy`,
  o nome do chefe. Toques são ignorados durante; com "reduzir movimento"
  no sistema, não aparece.
- Texto: `Pico.white`.
- Destaque: `AppColors.highlight` (`Pico.yellow`). Foco: `AppColors.focus` (`Pico.blue`).
- Ataque: `Pico.red`. Suporte: `Pico.orange`. Recuperação: `Pico.green`.
- Energia: `Pico.blue`.
- Raridade (`rarityColor`): Comum `Pico.lightGray`, Incomum `Pico.blue`,
  Raro `Pico.orange`.
- Família da carta (`familyColor`), sobre a caixa cinza da descrição:
  Projétil `Pico.peach`, Explosivo `Pico.orange`, Energia `Pico.blue`,
  Corpo-a-corpo `Pico.red`, Equipamento `Pico.lightGray`, Consumível
  `Pico.green`, Tático `Pico.pink`.

## Sprites

- Painéis: o sprite do estado (`panels/panel_panel*.png`) e, por cima, a
  moldura do lado dono do painel: `panels/panel-panelPlr.png` (jogadora) ou
  `panels/panel-panelEnemy.png` (inimigo). A moldura troca junto com o dono
  (Avanço, Colosso). Não há mais cor de fundo por lado.
- Personagens têm frames quadrados lado a lado: 16×16 na arte antiga, 24×24
  na nova (jogadora, capangas, Torreta, Colosso, Maestro) e 40×40 no Tanque
  de Guerra (`actors/Tank.png`), que ocupa 2 painéis lado a lado e é
  desenhado centrado entre eles. Inimigos usam 2 frames
  (parado, ataque); a jogadora usa 3 (parada, tiro, golpe/arremesso).
- Na batalha, tudo (painéis, unidades, obstáculos, projéteis, efeitos) é
  desenhado na mesma escala, 2×, para o pixel da arte ter o mesmo tamanho em
  todo lugar. Não escale um sprite para caber: quem precisa ser maior ou
  menor muda na própria arte.
- Escudo de energia (Escudo de Energia da jogadora, escudo frontal do
  Brute): `projeteis/eShld.png` em loop, 0,1 s por frame, centrado na
  unidade. O tamanho do frame é a altura do arquivo.
- Sinal de ataque: `actors/sign.png` (2 frames de 16×16, piscando a cada
  0,1 s) sobre a cabeça do inimigo no último 0,5 s antes de um ataque dele
  cair; some quando o ataque acontece. Os painéis em vermelho continuam
  avisando pelo tempo todo.
- Cartas melhoradas na fogueira têm "+" no nome, usam a mesma arte da
  carta base e são desenhadas no frame `chips/chipEvo.png` em vez do
  `chips/chip.png`.
- A carta é um retângulo 2:3: o frame `chips/chip.png` tem 32×48 e a carta
  é desenhada com a largura pedida e altura 1,5× ela. Na mão da batalha
  as cartas têm 36 de largura (54 de altura), para caber entre a grade e a
  borda de baixo.
- A arte das cartas cabe na janela preta do frame (22×13 px do frame):
  ícones de 8 px saem a 1,25×, artes maiores (32 ou 40 px) são reduzidas
  para caber. O custo fica no círculo azul, o dano no vermelho e o ícone do
  elemento entre os dois. A descrição começa com a família da carta
  (Projétil, Explosivo...), na cor dela.
- Cartas incomuns e raras têm uma borda na barra do nome, na cor da
  raridade; as comuns ficam com o frame original.

## Tipografia

Tamanhos em px virtuais, dentro da tela:

| Token | Tamanho | Uso |
| --- | --- | --- |
| `GbText.small` | 7 | legendas, preços, pilhas |
| `GbText.body` | 8 | texto normal, botões |
| `GbText.title` | 11 | título da tela |

- Nada menor que 7.
- Todo texto usa a fonte pixel `assets/fonts/pixel.ttf` (família `Pixel`,
  constante `pixelFont`), inclusive os textos desenhados pelo Flame.

## Foco e input

- Todo menu é jogado por toque. Teclado (setas, Enter, Esc) também funciona
  pelo foco do Flutter: as setas movem o foco, Enter confirma e Esc volta,
  onde houver para onde voltar.
- Botões são PET: fundo `Pico.midnight`, borda `Pico.lavender` de 0,5 px e
  dois cantos cortados. O foco é o cursor do Battle Network: o botão
  preenchido de `Pico.blue`, texto `Pico.midnight` e borda branca de 1,5 px.
  Com o mouse por cima, o botão fica `Pico.royal` com borda branca fina
  (o foco tem prioridade). Todos são `PetButton`. Os ícones dos cantos
  (pausa, deck, "?") também
  são PET, fora do foco do teclado. No mapa, o nó focado pelo teclado fica
  preenchido de `Pico.blue`, como um botão. O overlay de foco do Material
  não aparece nessa escala e não é usado.
- Na batalha:
  - Deslizar o dedo em qualquer lugar fora da mão e dos ícones move uma casa na direção dominante.
    Continuar arrastando sem soltar move mais uma casa a cada ~18 px
    virtuais, com no mínimo 0,3 s entre um passo e o próximo.
  - Segurar uma carta pausa a batalha (sem tela de pausa) e mostra a
    carta ampliada (80 px de largura) acima dela, para ler. Soltar o dedo
    sobre a carta a usa; arrastar para fora e soltar cancela. Enquanto a
    carta está segura, deslizar com outro dedo não move.
    Carta que põe algo na arena (torreta, Drone Médico, bobina,
    barricada, minas) sem painel livre para isso não é usada: fica na mão,
    sem gastar Energia, e toca o som de cancelar.
  - Swipe e toque que caem durante um cooldown ficam guardados por alguns
    ticks, em vez de se perderem.
  - Os ícones no topo pausam ou mostram o deck. No mapa, o botão "Deck"
    mostra o deck. Tocar em qualquer lugar fecha a pausa ou o deck. Na
    batalha, o deck tem abas: Compra (agrupada, sem revelar a ordem), Mão,
    Descarte e Deck; tocar fora das abas fecha.
  - A pausa tem Continuar, Ver deck, Manual (por cima da run; "Voltar"
    volta à pausa), Configurações e Abandonar run, que pede confirmação
    e termina a run com o relatório.
  - Teclado e mouse (desktop): setas/WASD movem; as cartas são do mouse.
    Passar o mouse sobre uma carta a mostra ampliada, com a moldura de
    seleção, sem pausar a batalha. Clicar e soltar dentro da carta a usa;
    soltar fora cancela, como o dedo, e enquanto o botão está apertado a
    batalha fica pausada. Não há teclas de carta.
- Swipe e cartas usam `Listener` puro, sem arena de gestos, para tocar
  uma carta com um dedo sem cancelar o swipe do outro.
- Vibração (`lib/ui/feedback.dart`):
  - toque em botão, carta, nó do mapa ou ícone: `tapFeedback` (leve,
    `lightImpact`). Botões novos passam o callback por `withTap`;
  - cada passo do swipe: `HapticFeedback.selectionClick`;
  - a jogadora toma dano: `hurtFeedback` (`heavyImpact`).
- Quem toma dano pisca em branco: 3 ticks branco, 3 normal, duas vezes
  (`hurtFlashTicks`).

## Tutorial de combate

A primeira batalha do Ato 1 da primeira run é o tutorial
(`lib/domain/battle/combat_tutorial.dart`). É uma luta de verdade, com
recompensa e XP, contra um Capanga Atirador na linha de cima. A "Central"
(o rádio da delegacia, não uma parceira) ensina uma coisa por vez e só
segue quando a jogadora faz o que foi pedido:

| Lição | Pede | Mão |
| --- | --- | --- |
| Movimento | andar até 2 painéis piscando (o 2º exige arrastar) | nenhuma |
| Mira | alinhar com o capanga e acertar o Tiro Rápido; errou, as cartas voltam | Tiro Rápido, Tiro Mirado |
| Ler carta | segurar (ou passar o mouse) e usar o Tiro Mirado | Tiro Mirado |
| Energia | gastar a Energia; tocar carta cara avisa que falta Energia | 2 Tiros Mirados, Granada |
| Desvio | escapar de 2 tiros; o 1º aviso congela a luta | Tiro Rápido |
| Turno | esperar a CARGA encher; a mão nova congela até agir | 5 do deck |
| Corrente | 3 Projéteis com até 2 s entre eles; quebrou, as cartas voltam | Tiro Rápido, Tiro Mirado, Escopeta |
| Combo | Gancho na linha do inimigo, depois Cacetete na frente dele | Gancho, Cacetete |

Depois vem a luta livre: o capanga volta com HP cheio, entra um segundo e
tudo funciona normalmente. Até lá, os inimigos não morrem (ficam com 1 HP),
o medidor só anda nas lições de Turno e a IA só age no Desvio e no Turno
(`BattleState.enemiesActive`, `gaugeRunning`, `enemiesMortal`, `dealHand`).

- A caixa da Central (`> CENTRAL`, moldura `AppColors.highlight`) fica
  embaixo da grade, entre as pilhas e a mão; trechos entre `*` saem em
  amarelo e o contador "1/2" aparece em lições que contam. Painéis-alvo,
  a carta pedida e a janela de status piscam com moldura amarela.
- Mão fantasma (`TutorialGhost`): uma mão semitransparente repete, em
  loop de 1,6 s, o gesto da lição: desliza da policial para o painel-alvo
  (mais longe na lição de arrastar), toca a carta pedida ou a segura (na
  lição de ler carta). Aparece nas lições de movimento, mira, ler carta e
  combo; some enquanto uma carta está segura e nos elogios. Com teclado e
  mouse, não desliza (andar é das teclas): só vai até a carta e clica e,
  na lição de ler carta, para sobre ela antes de clicar. Com "reduzir movimento", fica parada no fim do gesto. Arte:
  `assets/images/icons/ghost_hand.png`, 16×16 px, mão apontando para
  cima com a ponta do dedo no pixel (6, 1); sem o arquivo, um desenho
  provisório é usado. Ao tocar, ela encolhe um pouco e um anel
  `AppColors.highlight` marca o toque.
- Teclado e mouse: a última entrada da batalha decide os textos
  (`StarCopGame.keyboardInput`; começa ligado nos apps de desktop). Uma
  tecla troca para os textos de setas/WASD e de clicar e passar o mouse
  nas cartas; um toque de dedo volta aos de gestos. O mouse não troca o
  modo.
- Termina ao chegar na luta livre ou com "Pular tutorial" na pausa (pede
  confirmação). O save guarda só `tutorialDone`; quem já tinha XP de
  carreira antes dele não o recebe. Em Configurações, "Tutorial
  Ligado/Desligado" faz a próxima run começar (ou não) com ele.

## Carreira (metaprogressão)

Toda run, vencida, perdida ou abandonada, soma XP à carreira da policial
(`CareerProgress`, salvo no `shared_preferences`). As patentes ficam em
`lib/domain/meta/career.dart`: cada uma, ao ser alcançada, coloca um
pacote temático de cartas e relíquias nos pools das próximas runs.

- XP da run: 5 por andar, 3 por batalha vencida, +12 por elite, +40 por
  chefe e +60 por cumprir a missão.
- Liberar só alarga o pool, nunca deixa nada mais forte.
- Carta ou relíquia fora de qualquer pacote já começa liberada; uma
  carta nova entra liberada até ser posta num pacote.
- O save guarda só o XP total, nunca a lista do que foi liberado: dá
  para reorganizar os pacotes sem quebrar o progresso de ninguém.
- A run guarda o que estava bloqueado quando começou; uma patente
  alcançada no meio só vale para a próxima run.
- As cartas do deck inicial escolhido nunca ficam bloqueadas na run.
- Relíquias de chefe e de evento não entram nos pacotes por enquanto.
- A patente atual aparece embaixo dos botões do menu principal.

### Comendas

Os decks iniciais são liberados por comendas
(`lib/domain/meta/commendations.dart`), avaliadas no fim de cada run.
O save guarda só os números brutos (`CareerRecord`), nunca quais comendas
foram ganhas.

| Deck | Comenda |
| --- | --- |
| Padrão | liberado desde o início |
| Projétil | Primeira Missão: concluir o Ato 1 |
| Explosivo | Caçadora de Elites: 3 elites numa run |
| Corpo-a-corpo | Mão Pesada: vencer uma batalha só com cartas Corpo-a-corpo |
| Energia | Alta Voltagem: 100 cartas de Energia, somando as runs |

No fim de run, uma comenda ganha aparece na mesma janela da patente nova
(ou numa "NOVA COMENDA" só dela), em `Pico.green`, com o deck liberado.

### Compêndio

Cartas e relíquias de uma patente ainda não alcançada aparecem como
silhueta `Pico.darkGray`, com "Patente X" por cima (cartas) ou no painel
de detalhe (relíquias). Uma carta bloqueada não abre a visão ampliada.

### Nível de Ameaça

Depois da primeira missão cumprida, cada run pode ser jogada num Nível de
Ameaça (`lib/domain/meta/threat.dart`). O nível N soma os modificadores
de 1 a N; vencer uma run no nível N libera o N+1. Cada nível dá +10% de
XP na run. O save guarda só o nível mais alto vencido.

| Nível | Acrescenta |
| --- | --- |
| 1 | inimigos com +10% de HP |
| 2 | começa com 10 de HP máximo a menos |
| 3 | batalhas dão 25% menos Créditos |
| 4 | você sofre 15% mais dano |
| 5 | chefes com +20% de HP (sobre o +10%) |
| 6 | novo ato cura só 40% do HP perdido (em vez de 75%) |

No fim de run, um nível liberado aparece em `Pico.orange` na janela de
desbloqueios ("NOVA AMEAÇA" quando é a única novidade).
