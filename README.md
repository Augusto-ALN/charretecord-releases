<p align="center"><img src="guia/icone.png" width="96" alt=""></p>

<h1 align="center">Charretecord</h1>

<p align="center">O Discord de sempre, com lives e câmeras que vão direto do seu PC para o PC dos seus amigos.</p>

<p align="center"><b>🔞 Somente para maiores de 18 anos.</b></p>

<p align="center"><a href="https://github.com/Augusto-ALN/charretecord-releases/releases/latest"><b>⬇ Baixar a versão mais recente</b></a></p>

A voz continua sendo a do Discord. A live (tela, janela ou jogo) e a câmera vão direto de PC para PC, sem passar pelos servidores dele. Os botões de transmitir e de câmera do próprio Discord já usam o Charrete Live, então você usa tudo do jeito de sempre.

- Precisa do Windows 10 22H2 ou mais novo. Também tem uma [versão para Linux](#linux) e um [app para Android](#android), ambos experimentais: ainda não foram testados num Linux nem num celular de verdade.
- É um programa separado: não mexe no Discord instalado, e os dois podem ficar abertos ao mesmo tempo.
- Cada live aceita até 5 espectadores (dá para mudar nas opções).
- Só quem usa o Charretecord, com a mesma senha da sala, vê as suas lives e a sua câmera.
- Antes de instalar, veja [Segurança, privacidade e desempenho](#17-segurança-privacidade-e-desempenho): os riscos, para onde vão os dados e quanto o app consome.

## Começar a usar em 5 passos

1. **Instale.** Abra o **PowerShell** (menu Iniciar → digite *PowerShell*), cole o comando abaixo e aperte Enter. Ele baixa o instalador desta página de versões, confere se é o arquivo publicado e instala. O Charretecord abre sozinho no fim. Quer ler o [script](instalar.ps1) antes? Fique à vontade.

   ```powershell
   irm https://github.com/Augusto-ALN/charretecord-releases/raw/master/instalar.ps1 | iex
   ```

   Prefere baixar pelo navegador? Veja [Instalar](#1-instalar).
2. **Entre na sua conta do Discord**, como sempre (na primeira vez aparece uma tela de boas-vindas antes).
3. **Entre na sala do seu grupo.** Escolha um jeito:
   - **Alguém do grupo te convida:** entrem no mesmo canal de voz e peça para a pessoa clicar com o botão direito em você → **Compartilhar acesso à sala**. Confiram o código na call e clique em **Aceitar**. Veja [Convidar para as lives](#3-convidar-para-as-lives-sem-passar-a-senha).
   - **Você recebeu a senha da sala:** Configurações do usuário (engrenagem) → **Plugins** → **CharreteLive** → cole em **Senha da sala** → **Aplicar**.
   - **Você é o primeiro do grupo:** no mesmo lugar, clique em **Gerar senha forte** → **Aplicar**, e depois convide os amigos pela call. Veja [Configurar a sala](#2-configurar-a-sala).
4. **Entre num canal de voz com os amigos.** No painel "Voz conectada" aparece a linha **Charrete Live** com a bolinha verde e o mesmo `sala XXXX` em todos os PCs.
5. **Transmita ou assista.** Use o botão de **compartilhar tela** ou de **câmera** do próprio Discord e escolha **CharreteLive** para transmitir. Para assistir, clique no selo **AO VIVO** ao lado do nome de quem está transmitindo.

Pronto! As atualizações chegam sozinhas pelo app (botão **⟳** na barra do topo).

<p align="center"><img src="guia/chachan/apresentacao.png" width="260" alt="Cha-chan, a mascote do Charretecord, de óculos escuros"></p>

<p align="center"><b>Conheça a Cha-chan</b>, a mascote do Charretecord: um bichinho virtual que mora no app e passeia pela sua área de trabalho. <a href="#16-cha-chan">Saiba mais</a>.</p>

> 📜 **[Novidades do Charretecord](NOVIDADES.md)**: tudo o que ele faz a mais que o Discord, e as notas de cada versão. Dentro do app, o botão de **Novidades** (o ícone de página na barra do topo, ao lado do ⟳) abre as notas na hora.

## Sumário

- [Começar a usar em 5 passos](#começar-a-usar-em-5-passos)
- [Linux](#linux) (experimental)
- [Android](#android) (experimental)
- [Charrete FM](#charrete-fm) (ouvir YouTube, Spotify e rádios junto)
- [Figurinhas da Cha-chan](#figurinhas-da-cha-chan)
- [Modificador de voz](#modificador-de-voz)
- [Jogar junto](#jogar-junto-beta) (beta)
- [Sala de jogos da Cha-chan](#sala-de-jogos-da-cha-chan) (poker com os amigos)
- [PokeCâmbio](#pokecâmbio) (a cotação das moedas vira pokémon)

1. [Instalar](#1-instalar)
2. [Configurar a sala](#2-configurar-a-sala)
3. [Convidar para as lives (sem passar a senha)](#3-convidar-para-as-lives-sem-passar-a-senha)
4. [A linha Charrete Live](#4-a-linha-charrete-live)
5. [Transmitir](#5-transmitir)
6. [Durante a live](#6-durante-a-live)
7. [Assistir](#7-assistir)
8. [Câmera](#8-câmera)
9. [Pedir live](#9-pedir-live)
10. [Soundboard](#10-soundboard)
11. [Atalhos do teclado e do mouse](#11-atalhos-do-teclado-e-do-mouse)
12. [Volume de voz dos amigos](#12-volume-de-voz-dos-amigos)
13. [Atualizações](#13-atualizações)
14. [Problemas comuns](#14-problemas-comuns)
15. [Todas as opções](#15-todas-as-opções)
16. [Cha-chan](#16-cha-chan)
17. [Segurança, privacidade e desempenho](#17-segurança-privacidade-e-desempenho)

---

## 1. Instalar

<img align="right" src="guia/chachan/acenando.png" width="110" alt="Cha-chan acenando">

**Jeito mais fácil:** abra o **PowerShell** (menu Iniciar → digite *PowerShell*), cole este comando e aperte Enter:

```powershell
irm https://github.com/Augusto-ALN/charretecord-releases/raw/master/instalar.ps1 | iex
```

Ele baixa a última versão daqui, confere se o SHA-512 do arquivo é o mesmo publicado e instala. O Charretecord abre sozinho no fim. O [script](instalar.ps1) é curto e dá para ler antes de rodar. Baixado assim, o Windows não mostra a tela azul do SmartScreen, que aparece para arquivos baixados pelo navegador sem assinatura de código paga; veja [Atualizações assinadas](#atualizações-assinadas).

**Ou baixe manualmente** na [página de versões](https://github.com/Augusto-ALN/charretecord-releases/releases/latest) um destes arquivos:

| Arquivo | Para quem | Onde ficam seus dados |
|---|---|---|
| `Charretecord-Setup-x.y.z.exe` | Quem quer instalar como um programa normal, com atalho no menu Iniciar. | Na pasta do seu usuário do Windows. |
| `Charretecord-Portatil-x.y.z.zip` | Quem prefere não instalar nada. Extraia numa pasta e abra `charretecord.exe`. | Na pasta `Data`, ao lado do `charretecord.exe`. |

Na primeira vez, aparece uma tela de boas-vindas. Clique para continuar e entre na sua conta do Discord como sempre.

No Linux, veja [Linux](#linux).

> [!WARNING]
> **Aviso de "arquivo não confiável" (só baixando pelo navegador):** o instalador não tem assinatura de código de uma autoridade certificadora (é paga), então o Windows desconfia dele. As versões são assinadas pelo próprio Charretecord: veja [Atualizações assinadas](#atualizações-assinadas). Pelo comando acima isso não acontece.
> - **Zip:** antes de extrair, clique nele com o botão direito → **Propriedades** → marque **Desbloquear** → **OK**.
> - **Tela azul do SmartScreen:** clique em **Mais informações** → **Executar assim mesmo**.

## 2. Configurar a sala

Todo mundo que vai transmitir e assistir junto precisa usar a mesma **senha da sala**. É ela que separa o seu grupo do resto do mundo: tudo é criptografado com ela, e quem não tem a senha não vê as lives nem quem está online.

> Se você tentar abrir uma live ou a câmera sem ter sala, o Charretecord mostra um mini tutorial da Cha-chan e, no fim, a tela para colar a senha do grupo ou gerar uma forte. Depois de aplicar, **Continuar para a live** segue de onde você parou. O mesmo tutorial abre pelo botão **Configurar a sala** no painel da live.

1. Abra **Configurações do usuário** (a engrenagem no canto inferior esquerdo).
2. Na seção **Charretecord**, entre em **Plugins** e procure **CharreteLive**.
3. Cole a senha combinada com o grupo em **Senha da sala** e clique em **Aplicar**. Ela precisa ter **pelo menos 12 caracteres**, misturando letras, números ou símbolos (ou ser uma frase com 20 ou mais). O jeito mais fácil: uma pessoa do grupo clica em **Gerar senha forte**, que preenche o campo e copia a senha, clica em **Aplicar** e manda a senha para os outros por um lugar seguro. Por segurança, dá para trocar a senha no máximo 5 vezes a cada 10 minutos.
4. Escolha **Onde as lives aparecem**:
   - **Mesmo canal de voz** (padrão): você só vê as lives de quem está no mesmo canal de voz que você.
   - **Sempre**: todos com a mesma senha se veem, em qualquer canal ou até fora de chamada.

> [!TIP]
> Para chamar alguém para as suas lives **sem passar a senha**, veja [Convidar para as lives](#3-convidar-para-as-lives-sem-passar-a-senha).

> Copie e cole a senha em vez de digitar. Para conferir se todo mundo está com a mesma senha, compare o **código da sala** que aparece na linha Charrete Live (por exemplo, `sala 5B9B-21C4`): ele é igual em todos os PCs que usam a mesma senha.

**Senha fraca de versões antigas:** se a senha salva for fraca, o Charretecord troca por uma senha forte nova ao abrir e mostra uma janela com a senha nova (com **Mostrar** e **Copiar**). Para voltar à sala dos amigos, passe a senha nova para eles ou peça para alguém [convidar você](#3-convidar-para-as-lives-sem-passar-a-senha).

## 3. Convidar para as lives (sem passar a senha)

<img align="right" src="guia/chachan/cerveja.png" width="110" alt="Cha-chan brindando com uma cerveja">

Quer chamar alguém da call para ver as suas lives (e você as dela) sem mandar a senha da sala? Use o convite:

1. Com a pessoa **no mesmo canal de voz**, clique com o botão direito nela → **Compartilhar acesso à sala**. A opção só aparece para quem usa o Charretecord.
2. Antes de enviar, escolha se ela **também pode convidar outras pessoas**. Só quem tem a senha dá essa permissão; sem ela, a pessoa não repassa o convite.
3. Aparece um **código** nas duas telas (por exemplo `A68-556`). Confiram na call: se for igual, clique em **O código confere, enviar**. Se for diferente, cancele.
4. A pessoa vê o mesmo código e clica em **Aceitar**. Pronto: ela entra na sua sala e vocês veem as lives e câmeras um do outro, sem ela ver a senha.

- O convite vale **60 segundos** e só chega de quem está no seu canal de voz. Convites de outras pessoas são recusados sem aparecer.
- O convite segue **cifrado** até a pessoa, e a senha nunca sai do seu PC: o que vai é uma chave da sala, cifrada só para quem aceitou. Quem só observa os servidores de conexão não vê quem convidou quem; quem extrair a chave de dentro do app e já souber o ID do Discord de quem recebeu consegue ver o ID de quem convidou, mas nunca a chave da sala.
- Se a janela disser que o app dela não respondeu, ela precisa estar com o Charretecord aberto e atualizado (os dois na **1.7.24 ou mais nova**).
- **Para tirar alguém**, troque a senha: quem entrou por convite perde o acesso. Quem recebeu um convite pode sair em Configurações → Plugins → CharreteLive → **Sair desta sala**.

### Link de convite

Para chamar alguém que não está na call, ou deixar o convite fixado num canal:

1. Em Configurações → Plugins → CharreteLive, junto da senha da sala, clique em **Copiar link de convite**.
2. Mande o link no privado ou fixe num canal. Para quem tem o Charretecord, ele aparece como um convite de servidor: é só clicar em **Entrar**. Para quem ainda não tem, o link abre o site para baixar.

- Se a pessoa já está em outra sala, o app pergunta antes de trocar.
- O link leva uma **chave da sala**, não a senha. Como ele vai numa mensagem, **quem vê a mensagem consegue entrar**: num canal, todo mundo do canal. O Discord também recebe o link, como qualquer mensagem. Para não passar a chave por mensagem, use o convite pela call, acima.
- O link não expira. **Para cancelar**, troque a senha da sala.
- Só quem tem a senha, ou recebeu permissão para convidar, consegue copiar o link. Quem for entrar precisa da versão **1.7.41 ou mais nova**.

## 4. A linha Charrete Live

Quando você entra num canal de voz, aparece a linha **Charrete Live** no painel "Voz conectada", logo acima dos botões de câmera e de transmitir:

<img src="guia/painel.png" width="340" alt="Painel Voz conectada com a linha Charrete Live acima dos botões de câmera, transmitir, atividades e soundboard">

- **Bolinha verde**: pronto para transmitir e assistir. **Vermelha**: sem conexão com os servidores de encontro (veja [Problemas comuns](#14-problemas-comuns)).
- **`3/3`**: quantos servidores de encontro estão conectados.
- **`sala XXXX`**: o código da sua senha.
- **⟳**: abre a janela de atualizações.
- Passe o mouse em cima de "Charrete Live" para ver o estado de cada servidor e, durante a sua live, a qualidade com que ela está saindo.
- Avisos (relógio do PC errado, processador ou internet limitando a live) aparecem logo abaixo da linha, só quando há algum problema.

## 5. Transmitir

<img align="right" src="guia/chachan/apontando.png" width="110" alt="Cha-chan apontando">

Use o botão de **compartilhar tela** do próprio Discord: o do painel "Voz conectada" ou o da barra da chamada. Ele pergunta qual live você quer:

- **Live do Discord**: a transmissão normal do Discord, que quem não usa o Charretecord também vê.
- **CharreteLive**: direto de PC para PC, em alta qualidade, para quem usa o Charretecord com a mesma senha de sala.

Escolhendo a CharreteLive, abre o seletor do Charrete Live:

<img src="guia/seletor.png" width="680" alt="Seletor de fonte com abas Jogos, Telas e Aplicativos e opções de resolução, FPS e áudio">

- **Jogos**: jogos que o Discord reconhece e qualquer programa aberto em tela cheia.
- **Telas**: um monitor inteiro.
- **Aplicativos**: uma janela só, como o navegador, um editor ou um jogo em janela.
- **Resolução e FPS**: o padrão é 1080p a 60 fps. Mesmo com o jogo rodando a 120 fps ou mais, a live nunca passa do FPS escolhido. Se a internet de quem transmite for fraca, use 720p ou 30 fps.
- **Áudio**: transmitindo um **jogo ou aplicativo**, "Som deste app" manda só o som dele: música, chamada e outros programas ficam de fora. Transmitindo a **tela inteira**, "Som do PC (sem o Discord)" manda todo o som do computador, menos o do próprio Charretecord. Nos dois casos as vozes da chamada e as lives que você está assistindo ficam de fora, então ninguém ouve eco.

Qualquer outro caminho do Discord que iniciaria uma transmissão (o botão de transmitir um jogo detectado, o menu de transmissões, um pedido de transmissão) também abre o Charrete Live. Quando alguém abre uma live, a sala ouve um berro de bode bem baixinho.

### Jogos detectados

- Quando você abre um jogo durante a chamada, aparece a notificação "Transmitir jogo?".
- O atalho **Ctrl + Shift + F9** inicia ou para a live de qualquer lugar, até de dentro do jogo. Ele não pergunta nada: transmite o **aplicativo em foco** (a janela em que você está), com a resolução, o FPS e o áudio que você escolheu da última vez no seletor. Se o foco estiver no próprio Charretecord, ele transmite a tela onde está o mouse. Veja também [Atalhos](#11-atalhos-do-teclado-e-do-mouse).

> [!TIP]
> Nos jogos, prefira o modo **tela cheia sem bordas** (borderless). Na tela cheia exclusiva, dar Alt+Tab pode deixar a live preta.

## 6. Durante a live

- Quando a live abre, toca o berro de bode, o mesmo que os outros da chamada ouvem.
- A linha **Charrete Live** (acima dos botões de voz) mostra **AO VIVO**, o que você está transmitindo, quantos estão assistindo e o botão vermelho **Encerrar**. O mini player também tem **⏹ Encerrar sua live**.
- O botão de compartilhar tela fica **aceso**. Clicar nele **encerra** a live. A setinha ao lado dele **troca a fonte** (outra tela, janela ou jogo) **sem derrubar** quem está assistindo, e na troca dá para ligar ou desligar o áudio.
- A sua live aparece com o selo **SUA LIVE**, para você conferir o que os outros estão vendo. No quadro dela:
  - **⏹** encerra a live;
  - **🔄** troca a fonte;
  - **✕** só esconde a prévia (a live continua). Para ver de novo, clique no **AO VIVO** ao lado do seu nome na lista de voz.
  - A prévia da sua própria live de tela roda a 15 FPS, para poupar a placa de vídeo. Quem assiste recebe na qualidade que você escolheu.
- O atalho Ctrl + Shift + F9 também encerra.

## 7. Assistir

<img align="right" src="guia/chachan/coracao.png" width="110" alt="Cha-chan com um coração">

Quem está transmitindo aparece com o selo **AO VIVO** ao lado do nome, na lista do canal de voz. Enquanto você transmite, quem está assistindo a **sua** live aparece com um **olhinho**.

Quem usa o Charretecord aparece com o **ícone do Charretecord** (a cabra de óculos) à direita do nome e das tags, logo antes do **AO VIVO**, na chamada e na lista de membros, mesmo usando outra senha de sala. Só quem tem o Charretecord vê esse ícone, e todos precisam estar na **1.7.24 ou mais nova** para se verem. Para isso, cada app anuncia só um código curto que é compartilhado por cerca de mil contas do Discord: o aviso diz que alguém daquele grupo usa o Charretecord, nunca quem. Nenhum IP ou outro dado vai junto. Os IPs continuam indo só para quem tem a mesma senha de sala, e só na hora de assistir uma live.

### Prévia ao passar o mouse

Passe o mouse em cima de quem está ao vivo para ver o que está sendo transmitido. Clique no quadro ou em **Assistir live** para abrir.

<img src="guia/previa.png" width="600" alt="Lista do canal de voz com Bruno ao vivo e o cartão da prévia mostrando Jogo de Aventura e o botão Assistir live">

Também dá para clicar direto no selo **AO VIVO**, ou dar duplo clique no nome.

### Na chamada (padrão)

As lives e câmeras aparecem como quadros na **grade de vídeo da chamada**, ao lado das pessoas, como o Go Live do Discord:

<img src="guia/grade.png" width="700" alt="Grade da chamada com Ana, Bruno e Carla, a live do Bruno, a câmera da Carla e a live do Davi com o botão Assistir live">

- Ao abrir uma live (pela lista de voz, pela prévia ou pelo selo **AO VIVO**), o Charretecord vai direto para a tela da chamada.
- Lives que você ainda não abriu aparecem com o botão **Assistir live**. O **✕** no canto esconde esse quadro.
- **Clique** numa live ou câmera para **expandir**, igual a clicar numa pessoa da chamada: ela fica grande, e as pessoas e as outras lives vão para a faixa de baixo. Clique nela de novo para voltar à grade. Abrir uma live pela grade já expande ela.
- Com uma pessoa expandida, as lives e câmeras aparecem na faixa de baixo junto com as fotos, e um clique nelas troca o destaque.
- **Duplo clique** num quadro coloca a live em tela cheia.
- **Botão direito** num quadro abre o menu da pessoa que está transmitindo, igual ao de clicar nela na chamada (volume, silenciar, perfil...).
- Funciona com "Mostrar participantes sem vídeo" desligado: se tiver live ou câmera do Charrete Live, a grade continua aparecendo.
- Saindo da chamada (por exemplo, abrindo um canal de texto), o que você está assistindo continua num **mini player** no canto da tela. Clique nele para voltar para a chamada.

### Janela separada (legacy)

Se preferir o jeito antigo, mude **Onde mostrar as lives e câmeras** para **Janela separada** nas opções. As lives abrem num **palco** em cima do chat, com grade própria:

<img src="guia/palco-grade.png" width="664" alt="Palco com três lives em grade: a sua, a do Bruno e a da Carla">

*Em grade, todas as lives ficam do mesmo tamanho.*

<img src="guia/palco-destaque.png" width="664" alt="Palco com a live do Bruno em destaque e as outras em miniatura embaixo">

*Clique numa live para deixá-la em destaque, e as outras viram miniaturas. Para voltar à grade, clique de novo na live ou use o botão ▦. No topo do palco, **▴** recolhe sem parar as lives e **✕** fecha todas. Arraste a borda de baixo para mudar a altura.*

### Controles de cada live

Passe o mouse em cima de uma live para ver os controles e as estatísticas da conexão (tipo de conexão, resolução, FPS, velocidade e atraso):

<img src="guia/quadro-controles.png" width="317" alt="Live com a barra de controles: volume, mudo, destaque, miniplayer, tela cheia e fechar">

| Botão | O que faz |
|---|---|
| Volume e 🔊 | Ajusta ou silencia o som da live. Só aparecem quando a live tem som. |
| ＋ | **Amplificar**: para quem transmite com o som baixo. Cada clique aumenta o som dessa live (2x, 3x, 4x), e mais um clique volta ao normal. Um limitador evita que o som estoure. Vale só para essa live e só no seu PC; o volume padrão não muda. |
| ⤢ | Só na janela separada: coloca a live em destaque (o mesmo que clicar nela). |
| ⧉ | **Miniplayer**: uma janelinha flutuante que fica por cima de tudo, até de jogos sem bordas. |
| ⛶ | Entra na tela cheia. O mesmo botão sai dela, e duplo clique ou Esc também saem. |
| ✕ | Para de assistir essa live. Ela some da tela até você abrir de novo pelo AO VIVO. |
| ⏹ e 🔄 | Só na sua live: encerra, ou troca o que você está transmitindo. |

## 8. Câmera

O botão de **câmera** do Discord (no painel "Voz conectada" ou na barra da chamada) pergunta se você quer a **câmera do Discord** ou a **câmera CharreteLive**, que vai direto de PC para PC, em 720p.

- A câmera de quem ligar aparece **sozinha** para todos na chamada, com o selo verde **CÂMERA**. Para não abrir sozinha, desligue **Mostrar câmeras automaticamente** nas opções: aí ela aparece com o botão **Ver câmera**.
- A sua aparece espelhada, com o selo **SUA CÂMERA**. O **✕** nela desliga a câmera.
- Dá para transmitir a tela e ficar com a câmera ligada ao mesmo tempo.
- Quem usa o Discord normal (sem Charretecord) não vê a sua câmera.

## 9. Pedir live

Passe o mouse em alguém da chamada que não está transmitindo e use o botão de **pedir transmissão** do cartão. O pedido vai pelo Charrete Live: a pessoa recebe a notificação "Fulano pediu para você abrir uma live", e clicar nela abre o seletor de transmissão.

Para quem não usa o Charretecord, o botão continua mandando o pedido normal do Discord.

## 10. Soundboard

<img align="right" src="guia/chachan/musica.png" width="110" alt="Cha-chan ouvindo música">

Toque os seus próprios sons para quem está na chamada com você. Na chamada, clique no botão com o **rosto da Cha-chan**, ao lado do botão de soundboard do Discord, no painel de voz (ou em Configurações → Plugins → CharreteLive → **Abrir a soundboard**).

- O botão abre um painelzinho com os seus sons: **clique num som** para tocar. **Ver todos** abre a janela completa.
- A Charrete Soundboard tem **só os sons que você enviou**. Na janela completa, clique em **＋ Adicionar som**: mp3, ogg, wav… de até **15 segundos**. Os arquivos ficam **só no seu PC**: ninguém recebe o arquivo, só ouve o som enquanto ele toca.
- **Clique num som** para tocar. Ele vai como áudio ao vivo para quem está **no mesmo canal de voz**, com o Charretecord e a **mesma senha de sala**. Quem usa o Discord normal não ouve.
- Toca **um som por vez**, e o próximo só depois de **2 segundos** do fim do anterior.
- **Editar sons**: renomeie, reordene (↑ ↓), apague (🗑) ou dê **reforço** de 1,5x a 4x a um som que ficou baixo.
- **Atalhos**: em **Atalhos do teclado**, crie as ações **"Charrete Soundboard: som 1"** a **"som 12"**. O número é a posição do som na lista. Em jogos que rodam como administrador, talvez seja preciso abrir o Charretecord como administrador.

**Ouvindo a soundboard dos outros:**

- O volume das soundboards é **separado do microfone** das pessoas: Configurações → Plugins → CharreteLive → **Volume das soundboards**.
- **Quem está tocando**: enquanto alguém toca um som, o nome do som aparece em verde ao lado do nome da pessoa na lista de voz.
- Para **baixar ou silenciar a soundboard de uma pessoa**, clique nela com o botão direito → **Volume da soundboard** ou **Silenciar a soundboard**.
- Para **nunca ouvir soundboards**, desligue **Ouvir a soundboard dos outros** nas mesmas opções.

## 11. Atalhos do teclado e do mouse

Em Configurações → **Atalhos do teclado** (a tela do próprio Discord), dá para criar atalhos para qualquer ação, inclusive estas do Charrete Live:

- **Charrete Live: iniciar ou parar a live**
- **Charrete Live: escolher o que transmitir**
- **Charrete Live: parar a live**

Os atalhos funcionam **em qualquer janela**, até com um jogo em tela cheia aberto ou em outro monitor (para jogos que rodam como administrador, veja abaixo). Isso vale também para as ações de segurar, como falar ao pressionar.

- **Tecla exata:** o atalho guarda a tecla que você apertou. **Ctrl esquerdo** e **Ctrl direito** (e também Shift e Alt) são atalhos diferentes, e os **números do numpad** são diferentes dos números de cima do teclado. Atalhos gravados antes da 1.6.19 aceitam os dois lados; grave de novo para separar.
- **Botões do mouse:** na hora de gravar o atalho, aperte o botão do **meio**, **voltar** ou **avançar** do mouse, sozinho ou com Ctrl, Shift ou Alt.
- **Jogos que rodam como administrador** (por exemplo Where Winds Meet): o Windows não entrega o teclado a programas comuns enquanto um desses jogos está em foco. Para os atalhos funcionarem dentro deles, talvez você precise abrir o Charretecord como administrador: clique com o botão direito no atalho do Charretecord → **Executar como administrador**. Quando o Charretecord vê um jogo assim, mostra um aviso.
- O atalho próprio do plugin (**Ctrl + Shift + F9**) continua valendo e pode ser mudado ou desligado nas opções.

## 12. Volume de voz dos amigos

<img align="right" src="guia/chachan/carinho.png" width="110" alt="Cha-chan animada">

O Charretecord vem com o volume de voz liberado até **1000%** (no Discord, o máximo é 200%). Durante a chamada, clique com o botão direito no amigo → **Volume do usuário** e arraste além dos 100%.

Para mudar esse limite, vá em Configurações → Charretecord → Plugins → **VolumeBooster**.

**Vozes niveladas e sem cortes (PC):** o Charretecord nivela as vozes da chamada (quem fala baixo sobe, quem grita não estoura) e guarda um pouquinho de áudio de cada pessoa, para a voz não picotar quando a internet de alguém oscila. As duas opções ficam no **VolumeBooster**: **Nivelar as vozes** e **Voz sem cortes** (quanto mais forte, mais atraso).

**Áudio de alguém sumiu?** O Charretecord tenta recuperar sozinho em poucos segundos. Se não voltar, clique com o botão direito na pessoa → **Reiniciar o áudio desta pessoa**: o áudio dela é recriado na hora, sem sair da chamada.

### Leve e estável

- Durante as chamadas, o Windows não coloca o Charretecord em modo eficiência, para a sua voz não cortar com um jogo na frente. No fim da chamada ou da live, os ajustes de energia voltam como estavam.
- A soma do que as suas lives mandam fica em até 10 Mbps (ajustável em **Upload máximo das lives**), para sobrar internet para a sua voz.
- A detecção de jogos só roda durante as chamadas.
- Depois de 30 segundos com a janela **minimizada ou na bandeja** (fora de call), o Charretecord devolve ao Windows a memória que não está usando. Ao reabrir, o que for preciso volta sozinho. Em call nada muda.

## 13. Atualizações

<img align="right" src="guia/chachan/comemorando.png" width="110" alt="Cha-chan comemorando">

Clique no **⟳** da barra do topo (no canto direito, depois do botão de ajuda) ou no ⟳ da linha Charrete Live. Também dá para ir em Configurações → Plugins → CharreteLive → **Procurar atualizações**. Quando sai versão nova, aparece uma notificação "Charretecord: nova versão" (clique nela para atualizar), e os dois ⟳ ficam verdes; o da barra do topo também ganha uma bolinha. O Charretecord confere a cada 30 minutos.

Depois de atualizar, abre a janela de **Novidades**: na primeira vez ela mostra tudo o que o Charretecord tem; depois, só o que mudou. Para ver de novo, use Configurações → Plugins → CharreteLive → **Novidades do Charretecord**, ou leia o [histórico completo](NOVIDADES.md).

<img src="guia/atualizacoes.png" width="480" alt="Janela Atualizações do Charretecord com as versões do Charretecord, Vesktop e Vencord">

- Quando há versão nova, o botão vira **Atualizar para x.y.z**. Ao clicar, o app baixa a versão nova, fecha, troca os arquivos e abre de novo. Na versão portátil, a pasta `Data` (com o seu login) é mantida.
- Quando a atualização termina, toca um **berro de bode** e aparece o aviso "Charretecord atualizado".
- O app também confere sozinho a cada 3 horas e pergunta se você quer atualizar.
- **Vesktop** e **Vencord** são a base do app. As novidades deles chegam na próxima versão do Charretecord.

> [!IMPORTANT]
> As primeiras versões não tinham o botão ⟳. Se o seu painel do Charrete Live mostra "sinalização" no lugar de "sala XXXX", baixe e instale a versão mais recente pela [página de versões](https://github.com/Augusto-ALN/charretecord-releases/releases/latest). Depois disso, as atualizações chegam sozinhas.

## 14. Problemas comuns

<img align="right" src="guia/chachan/brava.png" width="110" alt="Cha-chan brava">

| O que acontece | Causa provável | O que fazer |
|---|---|---|
| Bolinha vermelha, "0/3" | A rede bloqueia a conexão que os PCs usam para se encontrar. É comum em redes de empresa ou faculdade e com antivírus rígido. | Teste em outra rede (por exemplo, com a internet do celular). Se funcionar, o problema é a rede. |
| Não vejo a live de ninguém | Senha da sala diferente, versões diferentes do Charretecord (todos precisam estar na 1.7.7 ou mais nova), ou vocês estão em canais de voz diferentes. | Compare o código `sala XXXX` na linha Charrete Live. Se for diferente, cole a senha de novo. Entrem no mesmo canal, ou usem o modo "Sempre". |
| Aviso "O relógio deste PC está X min adiantado/atrasado" | A data ou a hora do Windows está errada. | Nas configurações do Windows, vá em Hora e idioma e ligue **Definir horário automaticamente**. |
| A live de um amigo fica sempre em "conectando" e ele não tem o botão ⟳ | Ele está numa versão antiga, que não conversa com as novas. | Ele precisa baixar e instalar a versão mais recente uma vez. Veja [Atualizações](#13-atualizações). |
| A live aparece, mas fica em "conectando" | A rede de um dos dois não permite conexão direta. Acontece com alguns tipos de CGNAT, 4G/5G ou firewall. Deixar o IPv6 ligado no Windows costuma resolver. | Se não resolver, é preciso configurar um servidor TURN nas opções do plugin. Peça para quem cuida do Charretecord. |
| Live preta ou parada no jogo | Jogo em tela cheia exclusiva. | Use o modo "tela cheia sem bordas" no jogo. |
| Imagem travando em cenas pesadas do jogo | O jogo está usando a placa de vídeo inteira. | Durante a live, o Charretecord pede prioridade de tempo real na placa de vídeo (na NVIDIA, alta) e impede o Windows de pôr o app em modo eficiência quando o jogo cobre a janela. Quando falta força, a live prefere perder um pouco de nitidez a perder quadros. Em jogos que pesam muito no processador, uma live a **60 FPS** pode não ter folga: teste a live a **30 FPS** no seletor. Também ajuda desligar gravadores em segundo plano (Instant Replay da NVIDIA, gravação do Xbox Game Bar) e usar o jogo em **tela cheia sem bordas**. |
| Imagem borrada | O upload de quem transmite está no limite, porque cada espectador recebe uma cópia da live. | Baixe para 720p ou 30 fps no seletor. Passe o mouse na linha Charrete Live para ver o que está limitando. |
| Não vejo o ícone do Charretecord em alguém, ou o convite não chega | Um dos dois está numa versão anterior à 1.7.24. | Atualizem os dois pelo ⟳. |
| Ninguém ouve o som do jogo | A live foi iniciada com "Sem áudio". | Use a setinha do botão de transmitir para trocar a fonte e ligue o áudio ("Som deste app" numa janela, "Som do PC (sem o Discord)" na tela inteira). |
| Atalho não funciona dentro do jogo | Versão anterior à 1.6.19, ou o jogo roda como administrador. | Atualize pelo ⟳. Se o jogo roda como administrador (como o Where Winds Meet), abra o Charretecord como administrador: botão direito no atalho dele → **Executar como administrador** (veja [Atalhos](#11-atalhos-do-teclado-e-do-mouse)). |

## 15. Todas as opções

Ficam em Configurações → Charretecord → Plugins → **CharreteLive**:

| Opção | O que faz | Padrão |
|---|---|---|
| Senha da sala | Precisa ser igual em todos os PCs do grupo. Só quem tem a senha vê e assiste às lives. Mínimo de 12 caracteres, misturando letras, números ou símbolos. Só vale depois de clicar em **Aplicar** (até 5 trocas a cada 10 minutos). | vazia |
| Gerar senha forte | Cria uma senha aleatória, coloca no campo e copia para você mandar aos amigos. Clique em **Aplicar** para usar. | |
| Onde as lives aparecem | Só para quem está no mesmo canal de voz, ou sempre. | Mesmo canal |
| Onde mostrar as lives e câmeras | Na grade de vídeo da chamada, ou numa janela separada acima do chat (legacy). | Na chamada |
| Upload máximo das lives | Soma do que vai para todos os espectadores, dividida entre eles. Cada um recebe uma cópia da live pelo seu upload; se ele enche, a sua voz trava para os outros na chamada. Aumente se a sua internet tiver upload de sobra. | 10 Mbps |
| Som quando alguém entra na sua live | Toca o mesmo som do Discord quando alguém começa a assistir. | Ligado |
| Ouvir a soundboard dos outros | Desligado, nunca toca a soundboard de ninguém. | Ligado |
| Volume das soundboards dos outros | Volume dos sons das soundboards, separado do microfone das pessoas. | 70% |
| Mostrar câmeras automaticamente | A câmera de quem ligar aparece sozinha. Desligado, aparece com o botão "Ver câmera". | Ligado |
| Atalho | Tecla global para iniciar e parar a live. Deixe vazio para desligar. | Ctrl+Shift+F9 |
| Ação do atalho | Transmitir o aplicativo em foco sem perguntar, sempre abrir o seletor, ou repetir a última fonte. | Aplicativo em foco |
| Resolução e FPS | A qualidade que já vem marcada no seletor. | 1080p, 60 fps |
| Bitrate máximo | Limite de velocidade do vídeo, em kbps. Com 0, o app decide pela resolução. | 0 (automático) |
| Codec | Formato do vídeo. O automático usa H.264 pela placa de vídeo. | Automático |
| Áudio por padrão | Se o seletor já abre com o som do PC marcado. | Ligado |
| Máximo de espectadores | Quantas pessoas podem assistir à sua live (e à sua câmera). Cada uma usa parte do seu upload. | 5 |
| Jogar junto (beta) | Quem assiste pode pedir para controlar o jogo da sua live. Você aprova cada pedido. Veja [Jogar junto](#jogar-junto-beta). | Ligado |
| Detectar jogos | Reconhece jogos e programas abertos em tela cheia. | Ligado |
| Notificar jogo | Mostra "Transmitir jogo?" quando um jogo abre durante a chamada. | Ligado |
| Brokers, STUN e TURN | Servidores de encontro e de conexão. Só mexa se alguém do grupo pedir. | já configurados |

---

<sub>As imagens deste guia foram feitas com contas e vídeos de exemplo. Client mods violam os Termos de Serviço do Discord: use por sua conta e risco.</sub>

## 16. Cha-chan

<img align="right" src="guia/chachan/hamburguer.png" width="120" alt="Cha-chan comendo um hambúrguer">

A **Charrete-chan**, ou só **Cha-chan**, é a mascote do Charretecord. Ela aparece ao lado do nome de quem usa o Charretecord, nas notas de atualização e no botão com o rosto dela na **barra do topo**, que abre a janela dela.

**Ela é um bichinho virtual:**

- Para continuar viva, ela precisa de você **numa call de voz** no Charretecord **pelo menos 30 minutos por dia** (só estar online não conta). O dia em que ela chega não conta. Se um dia ficar abaixo disso, ela se vai, e dá para adotar outra.
- A **barriga**, a **felicidade** e a **energia** caem com o tempo. **Hambúrguer** enche a barriga. **Cerveja** (até 3 por dia), **brincar** (a cada 10 minutos) e **carinho** deixam ela feliz.
- **Energia e sono:** ela cansa ao longo do dia e recupera dormindo. Quando você não está em call e ela está guardada, ela dorme sozinha, e acorda quando você entra numa call ou solta ela na área de trabalho. O tempo com o Charretecord fechado também conta como sono. Dá para pôr para dormir e acordar (acordar cedo demais deixa ela de mau humor). Se a energia acabar, ela dorme sozinha. Dormindo, ela não come nem brinca.
- **Ofensiva:** quantos dias seguidos você cumpriu os 30 minutos de call, e o seu recorde. A janela dela também mostra quantos dias faltam para a próxima skin (7, 30, 100 e 365 dias de vida) e um **diário** com o que ela fez.
- O botão dela na barra do topo ganha um aviso quando ela está com fome, carente ou quando ainda faltam minutos no dia (a partir das 20h).
- **Não quer a Cha-chan?** Clique em **Desativar a Cha-chan** na janela dela, ou desligue em Configurações → Plugins → CharreteLive. Ela some do topo e da área de trabalho, e o tempo dela fica parado até você religar por lá.

<img align="right" src="guia/chachan/sentada.png" width="130" alt="Cha-chan sentada na borda de uma janela">

**Na área de trabalho:**

- Na janela dela, clique em **Soltar na área de trabalho**. Ela passeia pela tela, sobe em cima das janelas abertas e vai junto quando você arrasta a janela em que ela está (se você abaixar a janela, ela cai até ela).
- Em cima de uma janela, ela às vezes **senta na borda** com as pernas para fora, **espia por trás** dela ou **deita na borda** para cochilar. Ela também come e bebe com animação quando você dá hambúrguer ou cerveja.
- **Clique** nela para fazer carinho. **Arraste** para levar para outro lugar (ou jogar longe): ela fica pendurada pelo topete. **Botão direito** para dar hambúrguer, cerveja, brincar, pôr para dormir ou guardar. **Dois cliques** abrem a janela dela.
- **Interações com o PC** (botão na janela dela, ligado por padrão): com o **Bloodborne (bbport)** aberto, mesmo minimizado, ela corre atrás do seu **mouse**, pula nele e fica pendurada balançando (chacoalhe o mouse para ela soltar), pula em janelas da metade de baixo da tela para **relaxar** sentada na borda e de vez em quando traz um **bilhete**, puxando da beirada da tela uma janela do bloco de notas com um desenho em texto. Também dá para pedir um bilhete pelo botão direito nela. Com o jogo fechado, ou com um jogo em tela cheia na frente, ela não faz nada disso; fechando o jogo, ela solta o que estiver segurando.
- Parada, ela gasta muito pouco do PC (cerca de 2% de um núcleo).
- Ela fica na frente de tudo, até de jogos e vídeos em tela cheia (modo janela sem bordas). Para tirar da tela, use **Guardar a Cha-chan**.
- As partes transparentes em volta dela não atrapalham: o clique passa para a janela de baixo.

<img align="right" src="guia/chachan/rindo.png" width="130" alt="Cha-chan rindo e apontando">

**Reação a eventos de tela (experimental):**

- Na janela dela, ligue **Reação a eventos de tela**. Vem desligada. Logo abaixo dá para ajustar o **volume da risada**.
- Com o **Bloodborne (bbport)** aberto, quando aparece a tela de morte ("YOU DIED" ou "MORREU"), a Cha-chan aparece rindo e apontando para você, com risada. Se estiver guardada, ela aparece só para rir e vai embora. A janela dela conta quantas mortes ela já viu.
- Jogue em **janela** ou **tela cheia sem bordas**; em tela cheia exclusiva a tela pode não ser lida.
- A janela do jogo é lida em baixa resolução, na hora, só com o jogo em primeiro plano. Nada é salvo nem enviado. Desligando, o processo que olha a tela fecha na hora.

<img align="right" src="guia/chachan/pendurada.png" width="100" alt="Cha-chan pendurada pelo topete">

**Segredinho:** a Cha-chan tem um segredinho... ela gosta muito de carinho 💜

**Skins:** na janela dela, escolha a roupa da Cha-chan. A de **Natal** aparece nos dias 24 e 25 de dezembro, e vale também na área de trabalho.

**Tema de Natal (PC):** nos dias 24 e 25 de dezembro o Charretecord se enfeita com luzes, neve e uma paisagem. Dá para desligar na notificação de feliz Natal ou em Configurações → Plugins → CharreteLive.

**Em breve:** skins novas para a Cha-chan, liberadas conforme o tempo de vida dela.

---

## 17. Segurança, privacidade e desempenho

<img align="right" src="guia/chachan/sentada.png" width="110" alt="Cha-chan sentada">

### Riscos antes de instalar

- **Termos de Serviço:** clientes modificados violam os Termos de Serviço do Discord. O Discord pode, em tese, suspender ou banir contas que usam esse tipo de cliente. Use por sua conta e risco; se isso for um problema para você, use uma conta secundária.
- **Acesso à conta:** o Charretecord roda a versão web do Discord dentro do próprio app, como o Vesktop. Qualquer cliente modificado roda dentro da sua sessão do Discord e, em tese, teria como agir em nome da sua conta. Por isso você precisa confiar em quem publica o app.
- **Código-fonte:** o Charretecord é baseado no [Vesktop](https://github.com/Vencord/Vesktop) e no [Vencord](https://github.com/Vendicated/Vencord), mas **não é um projeto de código aberto hoje**: o código das partes próprias não está publicado. Ele é um projeto pessoal, feito para mim e para os meus amigos, e o código será liberado para todos quando o projeto parar de receber atualizações. Até lá, quem instala precisa confiar em quem publica.

### O que o Charretecord faz com a sua conta

- O login é o do próprio Discord e fica guardado na pasta de dados do app, no seu PC, como em qualquer navegador.
- As partes próprias do Charretecord **não leem, não guardam e não enviam** o token da sua conta para lugar nenhum.
- O Charretecord não tem servidor próprio nem coleta de dados de uso. O plugin **NoTrack** do Vencord, que vem ligado e não pode ser desligado, bloqueia a telemetria e os relatórios de erro (Sentry) do próprio Discord.

### Para onde vão os dados

| Para onde | O que vai | Quando |
|---|---|---|
| Discord | O mesmo que no Discord de sempre: mensagens, voz, chamadas. Se você mandar um [link de convite](#link-de-convite) numa mensagem, a chave da sala vai nela | Sempre |
| Brokers MQTT públicos: [EMQX](https://www.emqx.com/en/mqtt/public-mqtt5-broker), [HiveMQ](https://www.hivemq.com/mqtt/public-mqtt-broker/) e [Mosquitto](https://test.mosquitto.org/) (de terceiros, não do autor) | O "encontro" entre os PCs da mesma sala, **criptografado com AES-256-GCM** usando a senha da sala. Os brokers veem o seu IP e mensagens cifradas, não o conteúdo. A senha da sala nunca sai do seu PC. As mesas de [poker](#sala-de-jogos-da-cha-chan) passam por aqui, com as cartas de cada um cifradas mais uma vez | Com o app aberto |
| Brokers MQTT públicos, canal de presença | Um código curto de 5 caracteres que é compartilhado por cerca de mil contas do Discord, para o ícone de "usa o Charretecord" aparecer. Ele diz que alguém daquele grupo de contas usa o app, nunca quem. Não leva senha nem ID (os brokers, como qualquer servidor, veem o IP de quem conecta). Fica guardado nos brokers como mensagem retida, é renovado a cada 6 horas e os apps ignoram anúncios com mais de 30 dias | Com o app aberto |
| Cloudflare (`cloudflare.com/cdn-cgi/trace`) | Nada além da própria conexão: só lê a hora certa da internet, para as mensagens da sala valerem por poucos minutos | Ao aplicar a senha da sala |
| Servidores STUN do Google e da Cloudflare | O seu IP, para descobrir o caminho da conexão direta (como em qualquer chamada de vídeo pelo navegador) | Ao transmitir ou assistir |
| Os PCs dos amigos da mesma sala | A live, a câmera e o seu IP (a conexão é direta, de PC para PC, criptografada pelo WebRTC) | Só ao transmitir ou assistir |
| Servidor TURN | Nada: vem desligado. Só é usado se você mesmo configurar um | Nunca, por padrão |
| GitHub | Procura e baixa atualizações desta página de versões | A cada 30 minutos |
| YouTube | Os vídeos tocados na Charrete FM e, com um link do Spotify, a busca pelo nome das músicas dele | Só ao usar a Charrete FM |
| Spotify | O link colado e o seu IP, para ler a lista de músicas na página pública. Sem login e sem a sua conta | Só no PC de quem cola um link do Spotify na Charrete FM |
| [radio-browser.info](https://www.radio-browser.info) e o servidor da rádio | Qual rádio está tocando e o seu IP, como ao abrir a rádio no navegador | Só com uma rádio na Charrete FM |
| API do PokeCâmbio (`pokecambio.lyanjc.workers.dev`, de terceiros, não do autor) e GitHub (imagens dos pokémon, da [PokeAPI](https://pokeapi.co)) | Só o seu IP, como ao abrir um site: as cotações e os pokémon são consultados sem login e sem nada da sua conta | Só com a janela do PokeCâmbio aberta |

As configurações (senha da sala, opções, estado da Cha-chan) e as moedas do poker ficam só no seu PC.

### Permissões e por que existem

| O que | Para que | Quando |
|---|---|---|
| Atalhos globais do teclado e do mouse | Os atalhos funcionarem com outro programa em foco, como no Discord. O app só recebe as teclas que fazem parte de algum atalho cadastrado (com o atalho padrão da live, Ctrl+Shift+F9, só essas três); as outras nem saem do ajudante | Com algum atalho cadastrado |
| Lista de janelas abertas | Detectar jogos para o seletor de live, e a Cha-chan andar por cima das janelas | Em call, ou com a Cha-chan solta |
| Leitura da tela | Só a **Reação a eventos de tela** da Cha-chan, que vem **desligada**. Lê a janela do jogo em baixa resolução, na hora; nada é salvo nem enviado | Só ligada por você, com o processo do Bloodborne aberto e a janela dele em primeiro plano. Sem o jogo aberto, nem a janela em foco é consultada |
| Prioridade da placa de vídeo e do processo | A live não travar com um jogo pesado aberto | Só durante a live; volta ao normal no fim |
| Modo eficiência do Windows | O Windows não cortar a sua voz quando um jogo cobre a janela | Só em call; volta ao normal no fim |
| Administrador | Opcional: só para atalhos dentro de jogos que rodam como administrador, e para instalar o driver de controle do Jogar junto (uma vez) | Só se você pedir |
| Janela sempre na frente | Só a Cha-chan, quando você solta ela na área de trabalho | Até você guardar |

### Atualizações assinadas

Desde a 1.7.7, cada versão publicada vem com o arquivo `Charretecord-Assinatura-x.y.z.json`, que lista o SHA-512 de cada arquivo, e a assinatura dele (`.json.sig`, Ed25519). O app só instala uma atualização se a assinatura bater com a chave pública que vem embutida nele. A chave privada fica só no PC de quem publica, fora do GitHub, então quem tomasse esta página ou a conta do GitHub não conseguiria publicar uma atualização que o app aceitasse.

Chave pública do Charretecord:

```
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEA8C4YczDFNU9qPLlXMn3v3TFUshvN9F3/f4tsCRrrdfw=
-----END PUBLIC KEY-----
```

Para conferir uma versão à mão, baixe da página da versão o `Charretecord-Assinatura-x.y.z.json` e o `.json.sig`, salve a chave acima como `charretecord.pem` na mesma pasta e rode no **Git Bash** (vem com o [Git para Windows](https://git-scm.com/download/win)) ou num terminal do Linux:

```bash
base64 -d Charretecord-Assinatura-1.7.38.json.sig > assinatura.bin
openssl pkeyutl -verify -pubin -inkey charretecord.pem -rawin -in Charretecord-Assinatura-1.7.38.json -sigfile assinatura.bin
```

Tem que aparecer `Signature Verified Successfully`.

Depois, confira o SHA-512 do arquivo baixado com o que está no `.json` (no PowerShell: `Get-FileHash -Algorithm SHA512 .\Charretecord-Setup-1.7.38.exe`).

**Sobre o aviso do Windows:** o instalador não tem a assinatura de código de uma autoridade certificadora. Os certificados aceitos pelo SmartScreen são pagos, e as opções gratuitas existentes são só para projetos de código aberto aprovados; o Charretecord não gera dinheiro, então não tem esse certificado. Por isso o Windows avisa ao abrir um arquivo baixado pelo navegador. O comando `irm ... | iex` do [Instalar](#1-instalar) baixa o instalador direto da página de versões, confere o SHA-512 com o publicado e instala; ele não evita nenhuma verificação de vírus do Windows. Se preferir, leia o [script](instalar.ps1) antes de rodar, ou baixe pelo navegador.

### Desempenho

Medido no mesmo PC (Windows 11), com a mesma conta do Discord, o Charretecord 1.7.37 e o Discord oficial (1.0.9271) abertos lado a lado. A medida soma **todos** os processos de cada app (a coluna "Memória" do Gerenciador de Tarefas, com o grupo do app expandido), com a janela aberta e o app já assentado, em três rodadas de 30 segundos:

| Cenário | Charretecord | Discord oficial |
|---|---|---|
| Parado | ~580 MB, ~0,2% do processador | ~735 MB, ~0,1% do processador |
| Em call | ~720 MB, ~0,8% do processador | ~820 MB, ~0,4% do processador |
| Transmitindo em 1080p 60 FPS | ~840 MB, ~9% do processador | não dá para medir no Brasil* |
| Assistindo uma live em 1080p 60 FPS | ~780 MB, ~5% do processador | não dá para medir no Brasil* |

\* Desde agosto de 2026, o próprio Discord desliga a câmera e o compartilhamento de tela para contas no Brasil, por ordem da ANPD. Depois da liminar de dezembro, ele religou esses recursos no app oficial para contas com idade confirmada, mas nos clientes web (como o Vencord, o Vesktop e o Charretecord) o vídeo do Discord continua desligado pelo servidor dele. Por isso, não deu para medir o Discord com alguém assistindo. As lives do Charretecord são da Charrete Live, medidas na 1.7.38 com o mesmo método.

Para saber quanto disso é do Charretecord, o mesmo app foi medido com os recursos do Charretecord desligados (só o Discord web e a base Vesktop): os recursos do Charretecord somam uns **30 MB**; o resto é o próprio Discord rodando no Electron.

A soma dos processos varia com quantos servidores e canais você tem e com o que está aberto. No Gerenciador de Tarefas, expanda o grupo do app para ver todos os processos: olhar só uma linha mostra um número menor do que o total.

Na live, o que mais pesa é codificar o vídeo (transmitindo) ou decodificar (assistindo), feito pela placa de vídeo quando ela suporta. A soma do que as suas lives mandam fica em até 10 Mbps (ajustável em **Upload máximo das lives**).

### Reportar um problema de segurança

Veja a [política de segurança](SECURITY.md).

---

## Charrete FM

> Só no PC.

Ouça músicas e vídeos do YouTube, links do Spotify ou rádios ao vivo junto com a sala, todo mundo no mesmo ponto. Na chamada, clique no **📻** do painel de voz (ao lado do modificador de voz).

- Cole um link do YouTube e clique em **Tocar agora**, ou em **Pôr na fila** se já tiver algo tocando.
- **Playlists:** cole o link de uma playlist (pública ou não listada) e ela entra inteira na fila, até 100 vídeos. Se o link for de um vídeo dentro da playlist, começa por ele. Os mixes automáticos do YouTube não entram.
- **Rádios:** cole o link de uma estação do [radio-browser.info](https://www.radio-browser.info), ou o endereço do stream cadastrado lá, e a sala ouve ao vivo. Só tocam rádios com endereço `https`, e todos precisam da versão 1.7.41 ou mais nova.
- **Spotify:** cole o link de uma música, álbum ou playlist pública, sem login. O Charretecord lê a lista (até 100 músicas) e toca o vídeo de cada uma no YouTube, escolhido pelo nome e pela duração; de vez em quando pode vir outra versão da música.
- **Repetir:** **🔁 1** repete a música atual e **🔁 Tudo** repete a playlist inteira. Funciona melhor com todos na versão 1.7.43 ou mais nova.
- **Sem anúncios:** a Charrete FM bloqueia os anúncios do YouTube (pelo plugin BetterYouTubeEmbeds, que ela liga sozinha).
- Quem está na sala ouve junto: com **Onde as lives aparecem** em *Mesmo canal de voz*, são as pessoas do seu canal; em *Sempre*, todos com a mesma senha.
- **Pausar, pular, parar, repetir, a barra de tempo e a fila valem para todos.**
- **O volume e o mudo são só seus**: o controle fica no topo do painel. Mutar não para a música dos outros, e ao desmutar você volta no ponto certo.
- Cada PC toca direto do YouTube ou da rádio: a música não gasta a internet de quem colocou.
- Muitos vídeos que o dono bloqueia fora do YouTube voltam a tocar sozinhos em alguns segundos. Se não voltar, a Charrete FM avisa e pula para o próximo.

## Sala de jogos da Cha-chan

> Só no PC.

Clique no ícone de jogos da Cha-chan, no topo do Discord. A sala tem dois jogos: o poker e o [PokeCâmbio](#pokecâmbio).

**Poker da Cha-chan:** Texas Hold'em, de 2 a 9 pessoas, com ela de dealer.

- **Para jogar com os amigos:** todos precisam estar na mesma chamada, com a mesma [senha da sala](#2-configurar-a-sala) e na versão 1.7.47 ou mais nova. Um abre a mesa e os outros sentam. Cada vez dura 45 segundos, e quem fica duas vezes seguidas sem jogar levanta da mesa.
- **Nunca jogou?** Na primeira vez, a Cha-chan ensina numa mão guiada. Durante o jogo, você vê a ordem das mãos, o nome da sua, a chance de ganhar e se vale a pena pagar. Para rever, clique em **Aprender a jogar**.
- **Contra a Cha-chan:** um treino só seu, com fichas de mentirinha. Não precisa de chamada nem de senha, e não gasta moedas.
- **Moedas:** você recebe 5.000 grátis por dia, que não acumulam. O que lucrar na mesa vira moeda guardada, em qualquer servidor. São só da brincadeira: não valem dinheiro, não podem ser compradas e não passam para outro PC.
- **Gorjeta:** quem ganha a mão pode agradecer a dealer com 5%, 10% ou 25% do que ganhou. Se a gorjeta for boa, ela retribui.
- **Fotos e câmeras:** cada lugar mostra a foto da pessoa no Discord. Quem liga a [câmera do Charretecord](#8-câmera) aparece ao vivo no lugar da foto, para quem já está vendo a câmera dela na chamada. Vale também a do Discord, nos países em que ele libera o vídeo neste tipo de app.

O PC de quem abre a mesa embaralha e confere as jogadas, então ele conhece todas as cartas. Jogue com quem você confia.

## PokeCâmbio

> Só no PC.

A cotação de cada moeda do mundo em reais vira um número da Pokédex: 1 dólar = R$ 5,68 → **568**, o pokémon do dia do dólar. Abra a [sala de jogos](#sala-de-jogos-da-cha-chan), no topo do Discord, e escolha o PokeCâmbio: ele abre numa janela própria.

- **Consultar:** as 158 moedas, com o pokémon de cada uma. Veja o pokémon e passe dicas para os amigos adivinharem: inicial, tipos, estágio, textos da Pokédex e linha evolutiva, com os nomes escondidos. Dá para copiar cada dica ou todas juntas, já com spoiler do Discord.
- **Desafio da Cha-chan:** ela sorteia uma moeda e você adivinha o pokémon. Número, inicial, tipos e estágio vêm de graça; cada dica a mais custa 15 pontos. Ao digitar, aparecem os pokémon com aquelas letras.
- Acertar conta como **brincar** com a Cha-chan, e o placar (pontos, acertos e sequência) fica guardado no seu PC.
- As cotações são atualizadas uma vez por dia, então o pokémon de cada moeda muda no máximo uma vez por dia.

## Figurinhas da Cha-chan

Na barra do chat, ao lado dos botões de emoji e GIF, clique no **rosto da Cha-chan** e escolha uma das 25 figurinhas. Ela vai como imagem: **todo mundo vê**, até quem não usa o Charretecord.

## Modificador de voz

> Só no PC. Vem **desligado**.

Na chamada, clique no botão da **Cha-chan gritando**, ao lado do botão da Charrete Soundboard.

- Ligue a chave e escolha um modelo: **Voz normal**, cabra, robô, monstro, esquilo, criança, gigante, rádio, telefone, caverna ou alien. O **▶** de cada modelo deixa você ouvir a sua voz com ele antes de usar.
- **Editar modelos** abre o editor: crie um modelo novo e junte efeitos na ordem que quiser (tom, timbre, robô, tremolo, chorus, eco, reverb, distorção, filtro, equalizador e volume), cada um com os seus controles. Editar um modelo pronto salva uma cópia sua.
- **Exportar** baixa o modelo como um arquivo `.json`; **Importar** abre arquivos de outras pessoas. Assim dá para trocar vozes com os amigos.
- Ligar, desligar e trocar de modelo valem na hora, até no meio da chamada. Se o painel avisar que não achou o seu microfone, saia e entre de novo na chamada.
- O efeito entra depois da supressão de ruído do Discord, então ela não apaga o efeito.

## Jogar junto (beta)

> **Beta, em teste e ainda incompleto.** Só no Windows, só na CharreteLive (não na live do Discord).

Quem assiste a sua live pode pedir para jogar junto, como num Parsec, mas no jogo que você está transmitindo.

**Quem joga**

- Com a live aberta, clique no **🎮** da barra de baixo da chamada (ao lado do botão de desligar) para pedir. Quando aceitarem, aparece uma bolinha verde: clique de novo para jogar.
- A live abre em **tela cheia** e tudo vai para o jogo, inclusive o Esc. **Alt + Esc** sai do Jogar junto.
- **Mouse:** o modo aparece sempre na faixa de cima da tela cheia, e **Alt + M** troca entre eles:
  - **Automático** (o padrão): aponta como um cursor normal e, quando o jogo esconde o cursor para mexer a câmera, passa a mandar só o movimento, sem ficar preso na borda da tela. Quando o cursor volta (menus, mapa), volta a apontar.
  - **Câmera (FPS)**: sempre prende o mouse e manda só o movimento, para jogos de tiro.
  - **Ponteiro**: o ponteiro vai sempre para o mesmo ponto em que você aponta na live, bom para MOBA, menus e estratégia.
- Se você tiver um controle conectado, ele vai junto (se quem transmite liberar).
- O **⏏** no quadro da live devolve o controle.

**Quem transmite**

- O pedido mostra o que liberar: **teclado**, **mouse** e/ou **controle**.
- Enquanto alguém joga, um **painel no topo da tela** mostra quem está jogando e o que cada um pode usar. Um clique libera ou bloqueia cada coisa; **Tirar** tira o controle da pessoa. **Ctrl + Shift + F12** tira o controle de todo mundo na hora, de qualquer lugar.
- O teclado e o mouse só entram no programa da live, quando ele está na frente (o painel avisa se não estiver). Numa live da tela inteira, entram em qualquer janela, menos no próprio Charretecord.
- O controle de quem joga vira um **controle de Xbox virtual** no seu PC, pelo driver [ViGEmBus](https://github.com/nefarius/ViGEmBus), que **já vem com o Charretecord** (como no Parsec). Na primeira vez em que alguém joga com controle, o Windows pede permissão de administrador uma vez, o driver instala sem janelas e o controle conecta sozinho quando termina.

**Fluidez**

- Quem joga recebe a live a **60 FPS acima de tudo**: 720p, bitrate moderado e prioridade na rede; se faltar placa ou internet, a nitidez cai antes dos quadros. Quem só assiste fica em 720p a 30 FPS enquanto alguém joga.
- O painel mostra os FPS que a live está enviando e os que a captura está entregando. Se a captura ficar abaixo de 60 com o jogo aberto, o limite é o PC de quem transmite, não a internet.

**Se o teclado ou o mouse não entrarem:**

- Se quem transmite deixou o Charretecord na frente (por exemplo, ao aceitar o pedido), o jogo volta para a frente sozinho na primeira tecla ou clique. Outro programa na frente continua barrado, e quem joga vê um aviso.
- No modo **Câmera (FPS)**, clique ou aperte uma tecla para prender o mouse; o clique também vale no jogo.
- Se aparecer **"Seus comandos não estão chegando"**, os dois precisam estar com o Charretecord atualizado.
- Jogo aberto como administrador: o Windows barra os comandos e os dois veem um aviso. Abra o Charretecord como administrador também.

**Limitações:** alguns jogos com anticheat ignoram esse controle. Para desligar de vez: Configurações → Plugins → CharreteLive → **Jogar junto**.

## Linux

> [!WARNING]
> **A versão para Linux ainda não foi testada num Linux de verdade** (Ubuntu, Arch ou outra distro). Ela só foi aberta num ambiente de teste (WSL, o Linux dentro do Windows). Pode ter problemas que não aparecem no Windows, ou nem abrir. Se testar, conte o que aconteceu numa [issue](https://github.com/Augusto-ALN/charretecord-releases/issues), com a distro e a versão.

Para PCs de 64 bits (x64). Na [página de versões](https://github.com/Augusto-ALN/charretecord-releases/releases/latest), baixe um destes arquivos:

| Arquivo | Para quem | Como instalar |
|---|---|---|
| `Charretecord-Linux-x.y.z.AppImage` | Qualquer distro, sem instalar. | `chmod +x Charretecord-Linux-*.AppImage` e abra. Se reclamar do FUSE: `sudo apt install libfuse2t64` (Ubuntu 24.04 ou mais novo). |
| `Charretecord-Linux-x.y.z.deb` | Ubuntu, Debian, Mint, Pop!_OS. | `sudo apt install ./Charretecord-Linux-*.deb` |
| `Charretecord-Linux-x.y.z.pacman` | Arch, EndeavourOS, Manjaro. | `sudo pacman -U Charretecord-Linux-*.pacman` |

As atualizações chegam pelo app, como no Windows, conferidas pela mesma assinatura. O AppImage é trocado no lugar; no .deb e no .pacman o sistema pede a sua senha para instalar.

**O que muda em relação ao Windows:**

- **Wayland:** o app abre pelo XWayland, porque no Wayland uma janela não pode escolher a própria posição nem ver as outras. É isso que deixa a Cha-chan andar pela tela e os jogos serem detectados, mas ela só enxerga janelas do X11/XWayland. A maioria dos jogos (Steam/Proton, Wine) roda assim. Para abrir no Wayland mesmo: `CHARRETECORD_WAYLAND=1`.
- **Live no Wayland:** a tela ou janela é escolhida no seletor do próprio sistema, a cada live.
- **Som da live:** vem pelo PipeWire (o padrão no Ubuntu 22.10 ou mais novo e no Arch), sem o som do próprio Charretecord. Transmitindo uma janela, vai só o som daquele app, se ele estiver tocando algo.
- **Atalhos do teclado e do mouse:** funcionam nos jogos e nas janelas do X11. Para valerem em qualquer janela do Wayland e com os botões laterais do mouse, adicione seu usuário ao grupo `input` (`sudo usermod -aG input $USER`), saia da conta e entre de novo. Esse grupo deixa programas lerem o teclado, então só faça isso se confiar nos programas que você roda.
- **Cha-chan rindo da sua morte no Bloodborne:** experimental, só com o jogo numa janela do X11/XWayland.
- **Só no Windows:** prioridade da placa de vídeo durante a live e devolução de memória com o app minimizado.

## Android

> [!WARNING]
> **O app para Android é experimental e ainda não foi testado num celular de verdade**, só num emulador. Pode ter problemas que não aparecem no PC, ou nem abrir em alguns aparelhos. Se testar, conte o que aconteceu numa [issue](https://github.com/Augusto-ALN/charretecord-releases/issues), com o modelo do celular e a versão do Android.

Precisa do Android 8 ou mais novo. Na [página de versões](https://github.com/Augusto-ALN/charretecord-releases/releases/latest), baixe o `Charretecord-Android-x.y.z.apk` pelo navegador do celular e abra o arquivo. O Android pede para permitir a instalação de apps daquele navegador; o Play Protect também pode mostrar um aviso por ser um app de fora da loja (toque em **Instalar mesmo assim**).

**Por que não está na Play Store?** O Charretecord não recebe dinheiro, então também não vai gastar com ele: publicar na loja tem custo. Ele segue sendo feito com amor, e o APK fica aqui, de graça.

O app é o Discord da web com o Charretecord, no formato de celular: a lista de servidores e canais e a conversa ocupam a tela uma de cada vez (toque num canal para abrir a conversa; volte pela seta, pelo voltar do Android ou deslizando para o lado).

- **Funciona:** conversa, chamadas de voz, assistir às lives e câmeras dos amigos (toque na live para abrir em tela cheia deitada e toque de novo para voltar) e a sala compartilhada com o PC (use a mesma senha da sala).
- **Cha-chan:** fica só no app, como bichinho virtual. Ela não passeia pela tela e não reage aos jogos, e é separada da Cha-chan do PC.
- **Só no PC:** transmitir live e câmera, atalhos do teclado e do mouse e jogos detectados.
- **Configurações:** as do Discord demoram para abrir e podem travar um pouco no celular, porque são as mesmas do Discord de PC. A senha da sala fica num botão próprio (a chave, na barra de cima), sem precisar entrar nelas.
- **Chamada:** as vozes saem pelo viva-voz, ou pelo fone se houver um conectado.

As atualizações chegam pelo app, conferidas pela mesma assinatura. Todo APK é assinado com a mesma chave, então dá para instalar uma versão nova por cima sem perder nada.
