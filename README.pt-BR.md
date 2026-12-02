<p align="center"><img src="docs/img/logo.svg" width="96" height="96" alt="Dynamic Delay"></p>

<h1 align="center">Delay Dinâmico para OBS</h1>

[English](README.md) · **Português** · [Español](README.es.md) · Desenvolvido por [ragnarcb](https://github.com/ragnarcb) · **[Comunidade no Discord](https://discord.gg/crctbnQ2f8)**

Ligue e desligue o delay da sua live **a qualquer momento, com a transmissão no ar**, e tenha um kit completo em volta dele: apagar o que não pode ir ao ar, replay instantâneo, clipes, multistream, proteção contra queda de conexão e mais. Tudo fica num painel dentro do OBS que você monta do seu jeito.

![Bloco de delay: ao vivo, ajustando e com delay](docs/img/pt/painel-estados.png)

O "Stream Delay" que já vem no OBS só pode ser mudado com a live parada. Com o Delay Dinâmico você entra ao vivo normalmente e, quando precisar (spoiler, informação pessoal na tela, partida competitiva), aperta um botão e a live passa a ter 30 s de atraso. Aperta de novo e ela volta para o ao vivo, sem cair.

## Sumário

- [Funcionalidades](#funcionalidades)
- [Instalação](#instalação)
- [O painel](#o-painel)
- [O que o público vê](#o-que-o-público-vê)
- [Recursos em detalhe](#recursos-em-detalhe)
- [Atalhos](#atalhos)
- [Stream Deck](#stream-deck)
- [Solução de problemas](#solução-de-problemas)
- [Atualizar e desinstalar](#atualizar-e-desinstalar)
- [Segurança](#segurança)
- [Como funciona](#como-funciona)
- [API](#api)
- [Desenvolvimento](#desenvolvimento)
- [Limitações conhecidas](#limitações-conhecidas)
- [Apoie o projeto](#apoie-o-projeto)
- [Licença](#licença)

## Funcionalidades

**Delay**
- Liga e desliga o delay com a live no ar, com seus próprios botões de preset (10, 30, 60, 120 s por padrão; muitos campeonatos pedem de 120 a 300 s) e ajuste de ±5 s.
- **Desligar sozinho:** o delay desliga depois de 15 a 120 minutos, para não ficar ligado depois da ranqueada.
- Três jeitos de aplicar: **rebobinar** (sem congelar), mostrar uma **cena do OBS** sua, ou **congelar** a imagem.
- **Delay por cena:** o delay muda sozinho quando uma cena entra no ar (por exemplo, liga na "Ranqueada" e desliga na "Conversa").

**Proteção**
- **Apagar antes de ir ao ar:** vazou endereço, senha ou uma notificação? Um toque tira os últimos segundos antes de o público ver.
- **Botão de pânico:** cobre a live com uma cena, muta todo o áudio e apaga o que ainda não foi ao ar, num toque só.

**Conteúdo e alcance**
- **Replay instantâneo** dos últimos segundos no ar, como replay de jogada.
- **Clipes:** salva os últimos segundos em MP4, pronto para TikTok e Shorts.
- **Multistream:** Twitch, YouTube, Kick e qualquer destino RTMP/RTMPS ao mesmo tempo, com uma saída só do OBS. Escolha onde ligar a live com um botão só e dê a cada plataforma um bitrate próprio.
- **Proteção contra queda de conexão:** se a conexão com uma plataforma cair, o que não foi enviado fica guardado e é enviado quando ela voltar, e o público não perde nada.

**Controle**
- Um **painel dentro do OBS** feito de blocos: mostre só o que você usa, na ordem que quiser, e minimize os que abre pouco.
- **Todo recurso pode ser desligado de verdade**, não só escondido: um recurso desligado não faz nada.
- **O celular vira um Stream Deck:** uma grade de botões que você monta (delay, apagar, replay, clipe, pânico, cenas do OBS, mutar fontes de áudio, iniciar/parar transmissão e gravação), acesos com o estado ao vivo. Abre por QR code.
- **Atalhos** do OBS, **plugin do Stream Deck** e **comandos no chat da Twitch** para você e seus mods.
- **Widget na tela:** um selo minimalista que mostra para quem assiste que o delay está ligado e de quantos segundos, com estilo, tema, textos, cor e tamanho à escolha. Um clique adiciona no OBS.
- **Saúde da live:** bitrate vindo do OBS, estado de cada destino e um apito quando uma conexão cai.
- **Português, inglês e espanhol** em tudo.

**Leve:** nada é re-encodado. O relay só guarda e reenvia o vídeo que o OBS já codificou, com uso de CPU desprezível.

## Instalação

> Requisitos: Windows 10/11 e OBS Studio 28 ou mais novo, aberto pelo menos uma vez.

**[Baixar Dynamic-Delay-Setup.exe](https://github.com/ragnarcb/obs-dynamic-delay/releases/latest/download/Dynamic-Delay-Setup.exe)** (sempre a versão mais nova, português, inglês e espanhol no mesmo arquivo).

1. Abra e escolha o idioma. O Windows pode mostrar "O Windows protegeu o computador" enquanto o programa é novo e ainda não tem assinatura digital: clique em **Mais informações > Executar assim mesmo**.
2. Siga o assistente (boas-vindas, licença, instalar). Não precisa de administrador: instala para o seu usuário do Windows. Se o OBS estiver aberto, o instalador pede para fechar (o OBS regrava as configurações ao fechar).
3. A última tela mostra o que foi feito no OBS e oferece abrir o OBS.

![Instalador](docs/img/pt/instalador.png)

O instalador:
- copia o relay e o script do OBS para `%APPDATA%\obs-dynamic-delay`;
- importa o destino e a chave que já estavam no OBS, quando existem;
- faz o OBS transmitir pelo relay local (`rtmp://127.0.0.1:1935/live`) e desliga o Stream Delay nativo do OBS;
- adiciona o script e o painel **Delay dinâmico** ao OBS;
- guarda backup de cada arquivo que altera (`*.dd-backup` e `obs-service-backup.json`);
- aparece em **Configurações > Aplicativos** do Windows como **Dynamic Delay for OBS**, de onde desinstala certinho.

Cada release traz o SHA-256 dos arquivos em `SHA256SUMS.txt`, para você conferir o download (`Get-FileHash Dynamic-Delay-Setup.exe`).

No OBS, o painel fica em **Docks > Delay dinâmico**: arraste para onde quiser, por exemplo ao lado de "Controles". Se faltar a chave de transmissão, o painel pede em **Configuração**.

Faça antes uma live de teste ou não listada. O passo a passo está em [docs/TESTING.md](docs/TESTING.md).

## O painel

Cada recurso é um bloco. Em **Recursos e painel** cada um tem dois controles:

- **Ativo:** o recurso funciona. Desligado, ele não faz nada: os comandos dele são recusados (painel, atalhos, chat, Stream Deck), o trabalho em segundo plano para e o bloco some. Por exemplo, com o chat desligado o relay nem conecta na Twitch; com o controle pelo celular desligado o painel não fica aberto na rede; com replay e clipes desligados não se usa memória extra.
- **Painel:** mostra ou esconde o bloco, e as setas definem a ordem. Um recurso ativo mas escondido continua funcionando pelos atalhos, pelo chat e pelo Stream Deck.

Quem só quer o delay desliga todo o resto. O **Delay** é o núcleo e fica sempre ativo. Comandos no chat e controle pelo celular começam desligados.

![Recursos e painel](docs/img/pt/painel-personalizar.png)

Por padrão o painel mostra **Delay**, **Apagar antes de ir ao ar** e **Saúde da live**. Com todos os blocos ligados:

![Todos os blocos](docs/img/pt/painel-todos-os-blocos.png)

| Bloco | Para que serve |
|---|---|
| Delay | estado (AO VIVO, AJUSTANDO, DELAY, REPLAY, PÂNICO), atraso real para o público, liga/desliga, presets |
| Apagar antes de ir ao ar | tira os últimos segundos antes de o público ver |
| Replay instantâneo | repete os últimos segundos no ar |
| Clipes | salva os últimos segundos em MP4 e abre a pasta dos clipes |
| Botão de pânico | cena de cobertura, mudo e apagar num toque |
| Saúde da live | tempo no ar, bitrate do OBS, estado e bitrate de cada destino, alcançar depois de uma queda, apito de alerta |
| Multistream | destinos extras com nome, URL, chave e liga/desliga |
| Delay por cena | regras: cena X no ar liga, desliga, ou liga com N segundos |
| Comandos no chat da Twitch | canal, quem pode usar, nome do comando |
| Deck no celular | QR code do deck no celular e o editor dos botões |
| Proteção contra queda de conexão (sem bloco) | liga/desliga em Recursos e painel; os segundos guardados ficam em Saúde da live |
| Aviso de atualização (sem bloco) | liga/desliga em Recursos e painel |
| Stream Deck / API | token de acesso para o plugin e links prontos |
| Configuração (sempre aparece) | plataforma, URL, chave, o que o público vê ao ligar o delay, começar toda live com delay, idioma |

## O que o público vê

Para a live ficar 30 s atrasada, o público precisa "perder" 30 s em algum momento. Você escolhe como, em **Configuração > Ao ligar ou aumentar o delay**:

| Modo | O que o público vê ao ligar o delay |
|---|---|
| **Rebobinar** (padrão) | A live volta 30 s no tempo **na hora** e segue normalmente, sem congelar e sem cortar o som. O público revê os últimos 30 s. |
| **Mostrar uma cena do OBS** | O OBS troca por um instante para a cena escolhida (por exemplo, uma imagem "Aplicando delay..."), e essa imagem fica na tela, parada e sem som, enquanto o delay enche. Depois volta para a sua cena sozinho. |
| **Congelar a imagem** | A imagem da live congela no próximo quadro-chave, com o áudio mudo, enquanto o delay enche. |

Em todos os modos:

| Ação | Efeito para quem assiste |
|---|---|
| **Desligar o delay** | Corte seco para o presente: o trecho guardado é descartado e a live volta a ficar ao vivo (com precisão de cerca de 2 s). |
| **Aumentar / diminuir** | Aumentar aplica o modo escolhido só pela diferença; diminuir corta pela diferença. |
| **Encerrar a live com delay ligado** | O relay termina de enviar o trecho atrasado e só então encerra a live na plataforma. Para encerrar na hora, desligue o delay depois de parar. |

- **Rebobinar:** o relay guarda sempre os últimos segundos já enviados (uns 23 MB para 30 s a 6 Mbps). Se a live começou há menos tempo que o delay, ele volta o que tiver e congela só o restante. O salto acontece num quadro-chave, então pode voltar até cerca de 1 s a mais que o pedido.
- **Mostrar cena:** a cena aparece ao vivo por até 2 s (até o próximo quadro-chave) antes de ficar parada. Vídeos e animações da cena não andam. Se a cena não existir ou o script do OBS não responder, o relay congela a imagem da live.

Testes reais da saída (os números são os segundos do vídeo original):

**Rebobinar:** no segundo 6 a live volta para o 0 e segue atrasada, depois corta para o 24 quando o delay é desligado.

![Teste do modo rebobinar](docs/img/test-rewind.png)

**Congelar:** fica parada no 6 enquanto o delay enche, segue atrasada e corta para o 24.

![Teste do modo congelar](docs/img/test-freeze.png)

## Recursos em detalhe

### Apagar antes de ir ao ar

Com o delay ligado, o que você fez nos últimos segundos ainda não chegou ao público. Aperte **Apagar** (bloco, atalho, chat `!delay apagar` ou Stream Deck) e os segundos mais recentes (10 por padrão) saem do buffer. O público vê a live segurar o último quadro, sem som, no lugar do trecho, e depois seguir. O delay continua o mesmo. O trecho apagado também não vai para os clipes.

### Replay instantâneo

Repete os últimos segundos (10 por padrão) no ar e depois corta de volta para o delay normal. Funciona com ou sem o delay ligado.

### Clipes

Salva os últimos segundos (30 por padrão, até 120) como `clip_<data>.mp4` em `Vídeos\Dynamic Delay` ou na pasta que você escolher no bloco. Por padrão inclui o que ainda não foi ao ar, então dá para clipar algo que acabou de acontecer; ligue **Só o que o público já viu** para deixar de fora o trecho que ainda está no delay. H.264 + AAC vira MP4; outros codecs (HEVC, AV1) são salvos em FLV.

O clipe copia a live quadro a quadro, sem recodificar: ele tem **o mesmo tamanho e FPS da live**, mostrados no topo do bloco. Se o OBS roda a 30 FPS, o clipe sai em 30 FPS. Nesse caso o bloco oferece **Mudar o OBS para 60 FPS** (Configurações > Vídeo > Valores comuns de FPS; só com a live e a gravação paradas). O MP4 tem FPS constante (60/1, 30/1, 59,94 exatos), o que editores como CapCut e Premiere tratam bem.

| Opção do clipe | O que faz |
|---|---|
| Duração | 15 / 30 / 60 / 90 / 120 s, ou qualquer valor de 5 a 120 |
| Só o que o público já viu | termina o clipe onde o público está, não no momento ao vivo |
| Pasta dos clipes | onde os arquivos ficam (vazio = `Vídeos\Dynamic Delay`) |
| Mudar o OBS para 60 FPS | aparece quando o OBS roda abaixo de 50 FPS |

### Botão de pânico

Um toque: o OBS troca para a cena de pânico (por exemplo, "Volto já"), todo o áudio é mutado e, com o delay ligado, o que ainda não foi ao ar é apagado. Aperte de novo para voltar: a cena anterior volta e só as fontes que o pânico mutou são desmutadas.

### Multistream

Transmita para Twitch, Kick, YouTube, Facebook ou qualquer servidor RTMP(S) ao mesmo tempo. Adicione os destinos no bloco **Multistream**: escolha a plataforma (o endereço do servidor é preenchido), cole a chave e escolha se ele **inicia junto com a live**.

Com a live no ar, **Destinos agora** mostra cada destino com o estado e o bitrate e um botão **Entrar ao vivo** / **Parar**: cada um entra ou para sozinho, sem mexer nos outros nem no OBS. Mudanças na configuração valem na hora: um destino novo entra ao vivo (se estiver para iniciar junto), um removido para, uma chave ou endereço trocado reconecta. Um destino ligado no meio da live começa limpo, num keyframe. O deck no celular também tem um botão para isso (**Multistream: ligar/desligar um destino**, segurar para confirmar).

**Escolha onde ligar a live.** Antes da live, **Destinos agora** mostra o destino principal e os extras, cada um com uma caixa: marque onde quer entrar ao vivo (ou aperte **Só esta** ao lado de um) e aperte **Ligar a live**. O OBS entra ao vivo e só as plataformas marcadas recebem a live, sem trocar o destino principal nem mexer na configuração do multistream. A escolha fica salva para as próximas lives. O mesmo botão encerra a live (dois cliques). Precisa do script do OBS rodando.

**Bitrate próprio por plataforma.** Cada destino, inclusive o principal (em Configuração), tem o campo **Bitrate próprio (kbps)**. Vazio, a plataforma recebe o que o OBS manda. Com um valor, o relay recodifica o vídeo só para aquela plataforma, pela placa de vídeo (NVENC, AMF ou Quick Sync, e x264 se nenhuma funcionar), depois do delay, então apagar, replay e o resto funcionam igual; o áudio e a faixa da VOD da Twitch não são mexidos. Deixe o OBS no maior bitrate que você usa e baixe os outros: o OBS em 15000 para o YouTube e 6000 na Twitch, por exemplo. O status mostra *recodificado a 6000 kbps (NVENC)*. Um destino com bitrate próprio não segura mais o OBS no limite da plataforma dele (Twitch 6000, Kick 8000). Junto com o YouTube nem é preciso preencher: quando uma plataforma sem limite recebe o sinal do OBS, o OBS fica no bitrate dele e o relay recodifica a Twitch e a Kick para o limite delas sozinho, só enquanto o OBS mandar mais que isso. O instalador traz o ffmpeg para isso (GPLv3, veja `FFMPEG-NOTICE.txt`).

Cada destino recebe a live atrasada numa conexão própria, e um problema em um não afeta os outros. A sua internet precisa aguentar o bitrate uma vez para cada destino (dois a 6000 kbps precisam de uns 12 Mbps de upload).

### Proteção contra queda de conexão

Quando a conexão com uma plataforma cai, o relay guarda o que não conseguiu enviar (até 60 s por padrão, ajustável em **Saúde da live**) e envia depois de reconectar, no ritmo normal. Quem assiste naquela plataforma não perde nada; aquele destino fica esse tempo atrás, e o botão **Alcançar** traz de volta. Numa rede lenta demais para o bitrate, o relay pula para a frente em vez de ocupar cada vez mais memória.

### Delay por cena

Regras como "**Ranqueada** no ar: ligar com 60 s" e "**Conversa**: desligar". As cenas que o modo "mostrar cena" e o botão de pânico usam nunca disparam regras.

### Comandos no chat da Twitch

Ative em **Recursos e painel** e escreva o nome do seu canal no bloco **Comandos no chat da Twitch** (só o nome; um link `twitch.tv/...` também funciona). O relay lê o chat de forma anônima (sem login, sem token) e só aceita comandos de você, dos seus mods, ou também dos VIPs:

`!delay on` · `!delay off` · `!delay 60` (liga com 60 s) · `!delay 60 20m` (liga com 60 s por 20 minutos) · `!delay timer 20` / `!delay timer off` · `!delay apagar [s]` · `!delay replay [s]` · `!delay clipe [s]` · `!delay panico` (também em inglês: `on`, `off`, `censor`, `clip`, `panic`).

### Deck no celular

O celular (ou um tablet, ou um segundo monitor) vira um Stream Deck: uma grade de botões grandes em tela cheia, acesos com o estado ao vivo.

![Deck no celular](docs/img/pt/deck-celular.png)

1. Ative o **Deck no celular** em **Recursos e painel**.
2. Aponte a câmera do celular para o QR code do bloco (mesmo Wi-Fi). Na primeira vez o Windows pode pedir para liberar a conexão. Dica: adicione a página à tela inicial para abrir como um app.
3. Monte os botões no mesmo bloco: ação, alvo (cena, fonte de áudio ou segundos), texto, cor, ordem e número de colunas, e clique em **Salvar**. O celular pega o layout novo sozinho.

| Ação do botão | O que faz | Aceso quando |
|---|---|---|
| Delay: ligar/desligar, ligar, desligar, ligar com N s, ±N s | controla o delay | delay ligado (mostra os segundos) |
| Apagar antes de ir ao ar, Replay instantâneo, Salvar clipe | igual aos blocos | em replay |
| Botão de pânico | liga/desliga o pânico | pânico ligado |
| Alcançar depois de uma queda | descarta o atraso extra de um destino | um destino está atrás |
| OBS: trocar para a cena | coloca a cena no ar | a cena está no ar |
| OBS: mutar/desmutar fonte de áudio | alterna microfone, áudio do desktop, música... | a fonte está muda |
| OBS: iniciar/parar transmissão ou gravação | **segure** o botão para confirmar | transmitindo / gravando |

Os botões vibram ao tocar e tremem se algo deu errado. O link leva o token de acesso: quem tiver ele controla a sua live, então não compartilhe. No PC, "Abrir o deck neste PC" abre o mesmo deck no navegador.

### Widget na tela

Um selo discreto na live que mostra para quem assiste que o delay está ligado, e de quantos segundos. Minimalista por padrão, e cada parte pode ser mudada.

![Visuais do widget na tela](docs/img/pt/overlay.png)

1. Ligue **Widget na tela** em **Recursos e painel** (vem ligado) e abra o bloco dele.
2. Clique em **Adicionar na cena atual do OBS**: o script cria uma fonte de navegador chamada "Dynamic Delay overlay" no canto superior esquerdo. Mova e redimensione como qualquer fonte. Ou copie o link (`http://127.0.0.1:8787/overlay`) numa fonte de navegador você mesmo.
3. Personalize no mesmo bloco, com prévia ao vivo (os botões embaixo da prévia mostram cada estado):

| Opção | Escolhas |
|---|---|
| Estilo | pílula, cartão (segundos grandes), só texto |
| Tema | escuro, claro, contorno |
| Mostrar | ponto, texto, segundos, linha de progresso (cada um liga/desliga) |
| Textos | suas palavras para ativo, ajustando, replay e desligado (vazio = padrão) |
| Também | cor, tamanho (50 a 300%), alinhamento, fonte (sans, mono, condensada), tempo como `30s` ou `0:30`, esconder enquanto o delay está desligado |

Estados: **Delay** (ponto vermelho) enquanto o público está atrasado, **Ajustando** (âmbar, com a linha de progresso) enquanto o delay enche ou volta para o ao vivo, **Replay** (azul) durante um replay instantâneo. Com a live desligada ele mostra o delay configurado, para você posicionar e ajustar no OBS antes de entrar ao vivo (desmarque "Mostrar também com a live desligada" para escondê-lo offline, por exemplo ao gravar). Ao vivo, some enquanto o delay está desligado, a menos que você desmarque essa opção.

As mudanças aparecem na live na hora. Para um segundo visual em outra cena, adicione parâmetros no link, com os mesmos nomes das opções: `?style=minimal&scale=150&show_label=0&accent=22c55e`. O campo CSS personalizado da fonte de navegador também funciona. A página é só leitura e não precisa do token: ela só mostra o estado do delay.

### Eventos em tempo real para bots

Bots como Streamer.bot, SAMMI ou Advanced Scene Switcher podem escutar `/api/events` (Server-Sent Events, token em `?token=` ou no cabeçalho `x-dd-token`) e recebem um evento JSON a cada mudança: `delay_on` / `delay_off`, `delay_seconds`, `phase`, `replay_start` / `replay_end`, `censor`, `clip_saved`, `panic_on` / `panic_off`, `destination`, `auto_off_timer` e `auto_off`. A conexão começa com um retrato `hello` e manda um sinal de vida a cada 15 s.

```
event: delay_off
data: {"type":"delay_off","delay_seconds":60,"ts":1790481858596}
```

## Atalhos

Em **Configurações > Atalhos**, procure "Delay dinâmico":

| Atalho | O que faz |
|---|---|
| ligar/desligar | alterna entre ao vivo e com delay |
| ligar / desligar (voltar ao vivo) | define o estado do delay |
| aumentar / diminuir | soma ou tira 5 s (o passo muda nas opções do script) |
| apagar antes de ir ao ar | tira os segundos mais recentes que ainda não foram ao ar |
| replay instantâneo | repete os últimos segundos |
| salvar clipe | salva os últimos segundos em MP4 |
| botão de pânico | liga / desliga o modo pânico |

## Stream Deck

**Plugin (experimental):** baixe o `Dynamic-Delay-StreamDeck.streamDeckPlugin` nas releases e dê dois cliques. Arraste as ações "Dynamic Delay" para os botões; nas configurações de qualquer uma delas, cole o token de acesso do bloco **Stream Deck / API** do painel. O botão de delay mostra LIVE ou DELAY com os segundos atuais, e o de pânico mostra ON enquanto estiver ativo.

![Botões do Stream Deck](docs/img/streamdeck-keys.png)

O plugin foi testado com um Stream Deck simulado, ainda não num aparelho de verdade: avise se algo não funcionar.

**Sem o plugin:** use a ação "Website" com "Acessar em segundo plano" e um dos links do bloco **Stream Deck / API** (eles já têm o seu token).

## Solução de problemas

Não resolveu? Pergunte no [servidor do Discord](https://discord.gg/crctbnQ2f8) (#suporte) ou abra uma issue no GitHub.

| Sintoma | O que fazer |
|---|---|
| `[obs-dynamic-delay.lua] Error opening file: (null)` | O OBS ainda referencia um script que não existe, por exemplo após uma desinstalação incompleta. Veja [Desinstalar do jeito certo](#desinstalar-do-jeito-certo). |
| O painel mostra **RELAY FECHADO** | Normal enquanto o OBS está abrindo. Se continuar, abra **Ferramentas > Scripts**, confira se `obs-dynamic-delay.lua` está na lista e clique em "Reiniciar relay". |
| O painel diz que falta o token de acesso | Abra pelo OBS (menu Docks) ou pelo botão "Abrir painel" do script, não digitando o endereço. |
| **Plataforma reconectando** com erro | Quase sempre é chave ou URL errada. Confira em **Configuração**. |
| **OBS não configurado** | Clique em **Configurar o OBS automaticamente** no painel. |
| O OBS não consegue conectar ao servidor | O relay não abriu. Veja `%APPDATA%\obs-dynamic-delay\obs-dynamic-delay.log`. |
| O painel não aparece | **Docks > Delay dinâmico**. Se não estiver lá, rode o instalador de novo com o OBS fechado. |
| "O Windows protegeu o computador" | O exe não tem assinatura digital. Clique em **Mais informações > Executar assim mesmo**. |
| Os comandos do chat não fazem nada | Ative **Comandos no chat da Twitch** em **Recursos e painel** e escreva o nome do canal no bloco dele. O log (`obs-dynamic-delay.log`) precisa mostrar `[chat] joined #seucanal`. |
| O público só recebe 720p (ou a live trava) | O OBS estava mandando mais do que a plataforma aceita. Com o serviço Twitch/Kick o OBS limita o encoder sozinho; com o relay (um servidor personalizado) agora o script do OBS faz o mesmo: limite de bitrate (Twitch 6000, Kick 8000 kbps) e keyframe a cada 2 s, mantendo o seu 1080p. Em multistream com o YouTube (ou outra plataforma sem limite) o OBS não é limitado: o relay recodifica só a Twitch e a Kick para o limite delas. Vale quando o script carrega e a cada início de live, e não é aplicado se "Aplicar configurações do serviço" estiver desligado (Avançado) ou "Ignorar recomendações do serviço" estiver ligado (Simples). O painel avisa durante a live se o OBS estiver acima do limite. |
| O celular não abre o deck | Mesmo Wi-Fi, libere a conexão no aviso do firewall do Windows e use o link do QR code. |
| Um botão de cena ou áudio do deck não faz nada | O script do OBS precisa estar rodando (o deck mostra um ponto vermelho quando o relay não responde); confira o nome da cena ou da fonte no editor. |
| Quero voltar a transmitir sem o relay | **Configuração > Restaurar a configuração original de transmissão do OBS** (clique duas vezes para confirmar). |

Ao abrir uma issue, anexe o `obs-dynamic-delay.log`. As chaves de transmissão não aparecem nele.

## Atualizar e desinstalar

O relay consulta o GitHub por uma versão nova quando abre, a cada 6 horas e quando você clica em **Verificar agora** (Configuração > Geral > Atualizações, que também mostra "em dia" e o horário da última consulta). Versão nova aparece como faixa no painel, um aviso e uma linha no status do script no OBS (Ferramentas > Scripts). Com o **Aviso de atualização** desligado em Recursos e painel, nenhuma conexão é feita. Para atualizar, rode o `Dynamic-Delay-Setup.exe` novo: ele instala por cima e mantém sua configuração e suas chaves. Para desinstalar, veja [Desinstalar do jeito certo](#desinstalar-do-jeito-certo) abaixo. O instalador aceita as opções comuns do Inno Setup (`/SILENT`, `/VERYSILENT`, `/LANG=en|pt|es`).

### Desinstalar do jeito certo

> [!WARNING]
> **Não use Geek Uninstaller, Revo, IObit ou ferramentas semelhantes.** Use **Configurações > Aplicativos > Dynamic Delay for OBS** do Windows (ou menu Iniciar > Dynamic Delay for OBS > Desinstalar). Apagar a pasta ou usar uma limpeza forçada que pula o desinstalador pode deixar o OBS apontando para arquivos ausentes e um relay que não existe mais.
>
> Se a restauração falhar, o desinstalador oferece **Desinstalar mesmo assim e manter os arquivos de recuperação**. O OBS pode continuar apontando para o relay removido; restaure o serviço de transmissão manualmente com os backups dos perfis e as configurações preservadas. A desinstalação silenciosa aborta por padrão. No auxiliar, `--uninstall --quiet --force` permite recuperação incompleta e mantém os backups quando a restauração falha; se ela terminar com sucesso, limpa os arquivos de recuperação como na desinstalação normal. Não apaga o programa nem ignora a verificação de OBS aberto.

Se o OBS estiver aberto, a desinstalação para antes de remover o programa. Se a restauração falhar, ela para, a menos que você escolha explicitamente desinstalar mesmo assim. Feche o OBS e tente de novo; o `setup.log` na pasta de instalação informa o erro de restauração. Mantenha os arquivos de recuperação até concluir a nova tentativa.

1. Feche o OBS.
2. **Configurações > Aplicativos > Aplicativos instalados > Dynamic Delay for OBS > Desinstalar** do Windows.
3. Depois que a desinstalação terminar com sucesso, abra o OBS. O app restaura as configurações que alterou:
   - o seu serviço de transmissão (Twitch, Kick, YouTube...) com a conta conectada;
   - o Stream Delay do próprio OBS;
   - o bitrate e o intervalo de keyframe, se o script tinha ajustado para a plataforma;
   - o script e o painel saem de todos os perfis e coleções de cenas.
   Um valor que você mesmo mudou depois de instalar é mantido.

Novas alterações são registradas por campo e por perfil. Nas instalações antigas que só salvaram o arquivo completo do encoder, valores ambíguos de bitrate/keyframe são mantidos, sem adivinhar sua origem; o arquivo `.dd-backup` fica no perfil do OBS para recuperação manual.

**Já apagou com outro programa?** Arrume o OBS na mão:
1. **Ferramentas > Scripts:** selecione `obs-dynamic-delay.lua` (ele mostra o erro `Error opening file: (null)`) e clique em **−** para remover.
2. **Configurações > Transmissão:** escolha a sua plataforma de novo no lugar de "Personalizado" e clique em **Conectar conta** (ou cole a sua chave).
3. **Docks > Docks de navegador personalizados:** remova "Delay dinâmico".
4. **Configurações > Saída:** confira o bitrate e, na Twitch, a **Faixa de áudio da VOD** se você usa.
Ou instale o Dynamic Delay de novo e desinstale do jeito certo.

## Segurança

- Toda chamada à API precisa do token de acesso criado na primeira vez (`api_token` no `config.toml`). Sites abertos no seu navegador não conseguem controlar o delay nem ler a sua configuração.
- A API nunca devolve chaves de transmissão nem o token.
- Por padrão o painel só escuta no seu PC (`127.0.0.1`). O **deck no celular** (desligado por padrão) abre para a sua rede local, ainda protegido pelo token. Um botão do deck só executa a ação salva para ele no editor.
- Recursos desligados não fazem nada: sem conexão com o chat, sem porta na rede, sem buffers extras.
- O relay só abre alguns lugares fixos no seu PC quando pedido (o GitHub do autor, a página de releases, a seção de apoio, o convite do Discord e a pasta dos clipes).

## Como funciona

```
                  ┌──────────────────── obs-dynamic-delay (relay) ────────────────────┐
OBS ──RTMP──▶ 127.0.0.1:1935 ──▶ motor de delay ──▶ um cliente RTMP/RTMPS por destino ──▶ Twitch / YouTube / Kick
 ▲                                  │   ▲                      (buffer próprio: quedas, rede lenta)
 │ script Lua (atalhos, cenas,      │   └── HTTP 8787 + token ◀── painel dock · celular · Stream Deck
 │ pânico, config. do OBS) ◀── UDP 8788                ▲
 └────────────────────────────────── clipes (MP4) ◀────┘         chat da Twitch (IRC, só leitura)
```

- **Relay (Rust, `src/`):** recebe o RTMP do OBS, guarda os pacotes já codificados e os reenvia com o atraso atual.
  - Aumentar o delay: rebobinar devolve à fila os pacotes recentes já enviados; cena e congelar repetem um quadro-chave (mais áudio AAC mudo) até o buffer encher.
  - Diminuir corta no quadro-chave mais recente possível; apagar tira os pacotes mais novos que ainda não foram ao ar e segura o último quadro no lugar.
  - Os timestamps são reescritos para cada plataforma receber uma linha do tempo contínua, inclusive com B-frames.
- **Script do OBS (Lua, `obs/`):** atalhos, abre e fecha o relay junto com o OBS, avisa qual cena está no ar e aplica dentro do OBS o que o relay pede (configuração de transmissão, cena de delay, pânico). Usa o LuaJIT embutido no OBS, então não precisa instalar Python.
- **Painel (`src/panel.html`):** o relay grava como `dock.html` com o token, e o OBS carrega como dock.
- **Instalador (`src/installer.rs`):** o mesmo exe; aberto com dois cliques, configura o OBS.

**Por que Rust:** o trabalho pesado é um servidor e vários clientes RTMP que seguram minutos de vídeo em memória e reenviam tudo no tempo certo por horas. Rust entrega isso num único `.exe` sem dependências, sem pausas de coletor de lixo e com CPU quase zero.

## API

`http://127.0.0.1:8787`, com o token no cabeçalho `x-dd-token` ou em `?token=`. Os comandos aceitam GET e POST, então Stream Deck e bots usam direto.

| Rota | Ação |
|---|---|
| `/api/cmd/{cmd}` · `/api/cmd/{cmd}/{arg}` | `toggle`, `on`, `off`, `set/30`, `add/-5`, `censor[/s]`, `replay[/s]`, `clip[/s]`, `panic`, `catchup`, `autooff/20` (0 = cancela), `onfor/20` (liga por 20 min) |
| `/api/events` | eventos em tempo real (Server-Sent Events), veja [Eventos em tempo real para bots](#eventos-em-tempo-real-para-bots) |
| `/api/status` | estado em JSON (delay, motor, destinos, saúde, pânico, último clipe, eventos) |
| `/api/config` | lê (GET) ou muda (POST JSON, só os campos enviados) a configuração |
| `/api/obs/configure` · `/api/obs/restore` | pede ao script do OBS para configurar ou restaurar a transmissão |
| `/api/update/check` | consulta o GitHub por uma versão nova agora |
| `/api/output/{id}/{start,stop,toggle}` | liga ou desliga um destino da live em andamento (ids em `/api/status` > `outputs`) |
| `/api/obs/fps/{n}` | pede ao script do OBS para mudar o FPS do OBS (24, 25, 30, 48, 50 ou 60) |
| `/api/lan` | link e QR code do deck no celular |
| `/deck` · `/api/deck/press/{n}` | página do deck · executa o botão número n |
| `/api/obs/overlay` | pede ao script do OBS para adicionar o widget na cena atual |
| `/overlay` · `/overlay/state` | página do widget na tela e o estado dele (sem token: só leitura, só o estado do delay) |

A porta UDP `8788` aceita os mesmos comandos em texto (`toggle`, `set 30`, `censor`...) e os que o script do OBS usa.

## Desenvolvimento

Requer [Rust](https://rustup.rs) estável. Para o teste de ponta a ponta, também `ffmpeg` e `curl` no PATH.

```sh
cargo build --release                  # target/release/obs-dynamic-delay.exe (inglês)
cargo build --release --features pt    # o mesmo, português por padrão
cargo test                             # motor, FLV, clipes, config, chat, instalador, comandos
bash scripts/e2e-test.sh               # ffmpeg faz o papel do OBS e da plataforma
```

Rodar só o relay: `obs-dynamic-delay.exe caminho\config.toml`. Testar o instalador sem mexer no seu OBS: `DD_OBS_CONFIG_DIR`, `DD_INSTALL_DIR`, `DD_SKIP_OBS_CHECK=1`.

| Arquivo | Conteúdo |
|---|---|
| `src/engine.rs` | motor de delay: buffer, rebobinar, congelar, cortes, apagar, replay, captura para clipe, timestamps |
| `src/upstream.rs` | um cliente RTMP/RTMPS por destino, buffer de queda, alcançar |
| `src/ingest.rs` | servidor RTMP que recebe do OBS |
| `src/control.rs` | API HTTP (token, rede local, QR) e comandos UDP |
| `src/clip.rs` | gravação de clipes MP4/FLV |
| `src/chat.rs` | comandos no chat da Twitch |
| `src/installer.rs` | instalador com janelas e em texto |
| `src/i18n.rs` | textos em inglês, português e espanhol (macro `t!`; texto em espanhol que faltar sai em inglês) |
| `src/panel.html` | painel; cada bloco é uma entrada em `MODULES`, textos em `TEXT` |
| `src/deck.html` | deck no celular |
| `src/overlay.html` | widget na tela (fonte de navegador) |
| `obs/obs-dynamic-delay.lua` | script do OBS (textos pela função `L()`) |
| `streamdeck/` | plugin do Stream Deck e o gerador dos ícones |

**Criar um bloco novo no painel:** adicione o id em `ALL_MODULES` no `src/config.rs` e no `src/panel.html`, escreva a entrada em `MODULES` (`build()` monta o conteúdo, `update(status)` atualiza) e os textos nos dois idiomas.

**Publicar uma versão:** atualize `version` no `Cargo.toml` e no `manifest.json` do plugin, atualize o `CHANGELOG.md`, e então:

```sh
git tag vX.Y.Z && git push origin vX.Y.Z   # o workflow Release monta e publica tudo
```

O workflow (`.github/workflows/release.yml`) roda os testes, gera o `dist/Dynamic-Delay-Setup.exe` com `scripts/build_setup.ps1` (Inno Setup, `installer/setup.iss`), o plugin do Stream Deck e o `SHA256SUMS.txt`, e publica a release com as notas de `release-notes/vX.Y.Z.md`. No PC: `powershell -File scripts/build_setup.ps1` (precisa do Inno Setup 6: `winget install JRSoftware.InnoSetup`).

**Assinatura digital:** o `scripts/sign.ps1` assina o programa, o instalador e o desinstalador (Authenticode) assim que existir um certificado: no PC com `SIGN_PFX` / `SIGN_PFX_PASS`, no workflow com os secrets `SIGN_PFX_BASE64` / `SIGN_PFX_PASS` do repositório. Sem eles o build funciona igual, sem assinatura.

## Limitações conhecidas

- **Conta conectada:** com o Dynamic Delay instalado, o OBS transmite para um servidor personalizado (o relay), então a conexão da conta da Twitch/Kick e os docks dela não ficam disponíveis no OBS. A **Faixa de áudio da VOD** da Twitch funciona (OBS 30.2 ou mais novo): o instalador liga a opção do OBS que mostra essa faixa com servidor personalizado (**Configurações > Saída > Transmissão**), e o relay envia com o delay. Faça uma live curta de teste e confira a VOD uma vez depois de ligar.
- Testado de ponta a ponta localmente (ffmpeg fazendo o papel do OBS e das plataformas, OBS e Stream Deck simulados). Faça uma live de teste na sua plataforma antes de uma importante: [docs/TESTING.md](docs/TESTING.md).
- Só RTMP/RTMPS. WHIP, SRT e a "Transmissão aprimorada" (multitrack) da Twitch não passam pelo relay.
- O delay muda em quadros-chave (cerca de 2 s com o intervalo padrão do OBS).
- O exe não tem assinatura digital, então o SmartScreen do Windows avisa na primeira vez.
- O instalador configura o perfil do OBS em uso e uma instalação normal (não portátil) do OBS. Ele é para Windows; o relay e o script também rodam em Linux e macOS com configuração manual.

## Apoie o projeto

O Delay dinâmico é gratuito e vai continuar gratuito. Se ele ajuda nas suas lives e você quiser apoiar o desenvolvimento, dá para mandar uma doação em cripto. Obrigado!

<table>
<tr>
<td align="center"><img src="docs/img/donate/btc.png" width="140" alt="Bitcoin QR"><br><b>Bitcoin (BTC)</b></td>
<td align="center"><img src="docs/img/donate/eth.png" width="140" alt="Ethereum QR"><br><b>Ethereum (ETH)</b></td>
<td align="center"><img src="docs/img/donate/sol.png" width="140" alt="Solana QR"><br><b>Solana (SOL)</b></td>
</tr>
</table>

| Rede | Endereço |
|---|---|
| Bitcoin (BTC) | `bc1qvqtzjtfsrhucl4dkaj3hlc0x7h8lvm2252jars` |
| Ethereum (ETH) | `0x59398D8344bb6aB167DA68E1773096560Fab2258` |
| Solana (SOL) | `4Dn7niMomKZXmQKov8sKkknnCMMwmY4kDp6LejTrrDxJ` |

Mande só a moeda de cada rede para o endereço dela (BTC para o endereço Bitcoin, ETH ou ERC-20 na rede principal do Ethereum para o endereço Ethereum, SOL para o endereço Solana). Transferência de cripto não tem volta: copie o endereço daqui ou leia o QR code, e confira o começo e o fim do endereço na sua carteira antes de enviar.

Dar uma estrela no repositório e indicar para outros streamers também ajuda muito.

## Licença

**O Delay Dinâmico foi feito para ser gratuito.** Use para o que quiser, só não venda.

O código do Delay Dinâmico é aberto, sob a [licença MIT com a Commons Clause](LICENSE). Você pode usar, copiar, modificar e compartilhar, inclusive nas suas lives e nos seus projetos, desde que **dê os devidos créditos**: mantenha o aviso de copyright (`Copyright (c) 2026 ragnarcb`) e o texto da licença nas cópias e nos trabalhos derivados, e cite [ragnarcb](https://github.com/ragnarcb) como autor original.

A única coisa que você **não** pode fazer é **vender**: não pode cobrar pelo software em si, nem por um produto ou serviço cujo valor venha principalmente dele (incluindo hospedagem ou suporte pagos). Usar nas suas lives pode, inclusive nas monetizadas: isso é usar o programa, não vender.

Contribuições são bem-vindas: abra uma issue ou um pull request.

---

Desenvolvido por [ragnarcb](https://github.com/ragnarcb).
