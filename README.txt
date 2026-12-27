VOLKSWAGEN GOL G4 - add-on car for GTA VI
by zVipeer
Version 1.1

(Portugues mais abaixo)

==================================================
ENGLISH
==================================================
A new car of its own. It does not replace any car of the game.

FEATURES
- Full interior with working dials
- Working headlights, tail lights, brake lights and turn signals
- Wipers fitted to the windshield
- Hood, trunk and doors open
- Crash damage
- Takes the game's paint colours

YOU NEED
- GTA VI build 1.0.2.1
- The VODKA or LarpMoreBetter launcher
- s21carloader 1.3 or newer: https://github.com/Parricidium/s21carloader/releases
- Any mod menu with a vehicle spawner that supports add-on vehicles
Single player / offline only.
Made and tested on VODKA. Other setups have different mods and may behave differently.

INSTALL
1. Close the game.
2. Install s21carloader if you do not have it yet.
3. Copy the "mods" folder of this download into your launcher's folder and let it merge.
   It must look like this:
      <launcher>\mods\s21carloader.dll
      <launcher>\mods\s21carloader\s21build.exe
      <launcher>\mods\golg4.dll
      <launcher>\mods\golg4\s21car.json   (and the other files)
4. In the launcher's Mods tab, check that s21carloader and golg4 are on.
5. Start the game through the launcher. The first start takes a little longer.

UPDATING FROM 1.0
Close the game and copy the "mods" folder over the old one. Replace the files when asked.

SPAWN
Vehicle code:  0x94F2B19ACF97833E
Name:          golg4

OPTIONAL: SPAWN MENU (only if your mod menu does not list the car)  [BETA]
The folder "optional-spawner" has a small menu that spawns this car.
It needs VISE with its Luau plugin (0.7.1 or newer): https://github.com/letilav0/VISE
1. Copy the "scripts" folder from optional-spawner into your launcher's folder (next to
   vise.ini) and let it merge.
2. Open the menu in one of two ways:
      - press the COMMA key  ,
      - or open the "Gol G4" app on the in-game phone (no key needed)
3. Choose Spawn. The car appears in front of you. Stand in an open place.

CHANGE THE KEY
Everyone has different mods, so that key may already be taken or blocked in your game.
Open scripts\lib\golg4_config.luau in Notepad, change MENU_KEY and save. The file lists
every key you can use, with its name and code. You can also turn the key or the phone
app off there. The app needs a free spot on the phone; if it does not show, use the key.

REMOVE
If you own the car or parked it in a garage, sell it and save first. Otherwise that save
can stop on a black screen. If it happens, put the car back.
Then delete mods\golg4.dll and the folder mods\golg4.
Spawn menu: delete scripts\golg4_spawner.luau, and golg4_config.luau and golg4_icon.png
in scripts\lib.

IT DOES NOT SHOW UP?
- Open mods\s21carloader\s21build_sortie.txt. It says what went wrong.
- "the game's folder is not found": create mods\s21carloader\s21carloader.ini with one line:
      game=D:\path\to\your\game
- "would run past the archive": the loader has no room for all your add-on cars together,
  and then loads none of them. Turn another add-on car off in the Mods tab.
- The dials stay still: another mod replaces the game's data.rpf, where the list of live
  dials is. Turn that mod off to have them.

RE-UPLOADING
Please do not re-upload this mod to other websites, in full or in part, and do not sell
it or put it behind paid links. Share the link to the original page instead:
https://github.com/dsvipeer/VW-Gol-G4-GTA6
Videos and screenshots are welcome.
The GTA VI conversion, texts, pictures and spawn menu are by zVipeer. The original 3D
models belong to their authors.


==================================================
PORTUGUES
==================================================
Um carro novo (add-on). Nao substitui nenhum carro do jogo.

RECURSOS
- Interior completo com painel funcionando
- Farois, lanternas, luz de freio e setas funcionando
- Limpadores ajustados ao para-brisa
- Capo, porta-malas e portas abrem
- Danos de batida
- Usa as cores de pintura do jogo

VOCE PRECISA DE
- GTA VI versao 1.0.2.1
- Launcher VODKA ou LarpMoreBetter
- s21carloader 1.3 ou mais novo: https://github.com/Parricidium/s21carloader/releases
- Qualquer mod menu com spawner de veiculos que suporte carros add-on
Somente um jogador / offline.
Feito e testado no VODKA. Outras instalacoes tem mods diferentes e podem se comportar
de outro jeito.

INSTALACAO
1. Feche o jogo.
2. Instale o s21carloader, se ainda nao tiver.
3. Copie a pasta "mods" deste download para a pasta do seu launcher e aceite mesclar.
   Deve ficar assim:
      <launcher>\mods\s21carloader.dll
      <launcher>\mods\s21carloader\s21build.exe
      <launcher>\mods\golg4.dll
      <launcher>\mods\golg4\s21car.json   (e os outros arquivos)
4. Na aba Mods do launcher, confira se s21carloader e golg4 estao ligados.
5. Abra o jogo pelo launcher. A primeira vez demora um pouco mais.

ATUALIZAR DA 1.0
Feche o jogo e copie a pasta "mods" por cima da antiga. Substitua os arquivos.

COMO CRIAR O CARRO
Codigo do veiculo:  0x94F2B19ACF97833E
Nome:               golg4

OPCIONAL: MENU PARA CRIAR O CARRO (so se o seu mod menu nao mostrar o carro)  [BETA]
A pasta "optional-spawner" tem um menu pequeno que cria este carro.
Precisa do VISE com o plugin Luau (0.7.1 ou mais novo): https://github.com/letilav0/VISE
1. Copie a pasta "scripts" de dentro de optional-spawner para a pasta do seu launcher
   (ao lado do vise.ini) e aceite mesclar.
2. Abra o menu de um destes jeitos:
      - aperte a tecla VIRGULA  ,
      - ou abra o app "Gol G4" no celular do jogo (sem tecla)
3. Escolha Spawn. O carro aparece na sua frente. Fique em um lugar aberto.

TROCAR A TECLA
Cada um tem mods diferentes, entao essa tecla pode estar ocupada ou bloqueada no seu jogo.
Abra scripts\lib\golg4_config.luau no Bloco de Notas, mude MENU_KEY e salve. O arquivo
lista todas as teclas que voce pode usar, com nome e codigo. La voce tambem pode desligar
a tecla ou o app do celular. O app precisa de um espaco livre no celular; se ele nao
aparecer, use a tecla.

REMOVER
Se voce tem o carro ou guardou em uma garagem, venda e salve antes. Senao esse save pode
parar em uma tela preta. Se acontecer, coloque o carro de volta.
Depois apague mods\golg4.dll e a pasta mods\golg4.
Menu: apague scripts\golg4_spawner.luau, e golg4_config.luau e golg4_icon.png em
scripts\lib.

O CARRO NAO APARECE?
- Abra mods\s21carloader\s21build_sortie.txt. Ele diz o que deu errado.
- "the game's folder is not found": crie mods\s21carloader\s21carloader.ini com uma linha:
      game=D:\caminho\do\seu\jogo
- "would run past the archive": o loader nao tem espaco para todos os seus carros add-on
  juntos, e entao nao carrega nenhum. Desligue outro carro add-on na aba Mods.
- Os ponteiros do painel nao mexem: outro mod substitui o data.rpf do jogo, onde fica a
  lista dos paineis. Desligue esse mod para eles funcionarem.

REPOSTAGEM
Por favor, nao reposte este mod em outros sites, inteiro ou em partes, e nao venda nem
coloque atras de links pagos. Compartilhe o link da pagina original:
https://github.com/dsvipeer/VW-Gol-G4-GTA6
Videos e capturas de tela sao bem-vindos.
A conversao para GTA VI, os textos, as imagens e o menu de spawn sao de zVipeer. Os
modelos 3D originais pertencem aos seus autores.
