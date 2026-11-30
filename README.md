# Demo - Trilha da Caveira

Demonstração de uma fase de plataforma 2D *side-scroll* inspirada na travessia da trilha até a **Pedra da Caveira**, localizada em Itapajé, Ceará. O jogador atravessa a trilha, evita insetos no caminho, coleta itens e tenta chegar até a Pedra da Caveira.

No jogo, essa travessia foi adaptada para uma fase de plataforma lateral, com obstáculos, inimigos e itens coletáveis.

## Tema

O jogo se passa durante a travessia da trilha até a Pedra da Caveira, em Itapagé, Ceará.

O objetivo do jogador é atravessar a trilha e chegar ao final, onde está a Pedra da Caveira. Durante o caminho, ele encontra alguns besouros que não podem ser tocados de lado: para derrotá-los, o jogador deve pular em cima deles. Também é possível coletar itens pela trilha para ganhar pontos.

O jogador começa com **2 vidas**. Ao perder as duas vidas, aparece a tela de **Game Over**.

## Como jogar

| Ação | Controle |
|---|---|
| Andar para a esquerda | Seta esquerda / A |
| Andar para a direita | Seta direita / D |
| Pular | Barra de espaço / W / Seta para cima |
| Abaixar | Seta para baixo / S |

## Objetivo

- Atravessar a trilha até a Pedra da Caveira.
- Coletar itens para aumentar a pontuação.
- Evitar contato lateral com os inimigos.
- Pular sobre os inimigos para destruí-los.
- Chegar à área final da fase para vencer.

## Mecânicas implementadas

### Cenário

O cenário foi construído com **TileMap** e **TileSet** configurados no Godot.

- Os tiles sólidos possuem colisão física configurada.
- Foi utilizado AutoTile para facilitar o encaixe visual dos tiles.

### Personagem

O jogador foi implementado com o nó **`CharacterBody2D`** e é movimentado por meio da propriedade **`velocity`**.

- O jogador pode andar para a esquerda e para a direita.
- O jogador pode pular.
- O jogador possui animações de correr, pular, abaixar, receber dano e quando está parado.
- O jogador possui uma **Hitbox** e **Hurtbox**, usados para causar e receber dano dos inimigos.

### Inimigos

Os inimigos são besouros que atravessam a trilha.

- Foram criados como cenas externas reutilizáveis.
- Possuem animação.
- Podem causar dano ao jogador.
- Podem sofrer dano quando o jogador pula sobre eles.
- Possuem movimento pela fase.
- Possuem Hitbox e Hurtbox para as interações de dano.

### Itens

Pela trilha existem itens coletáveis.

- Ao serem coletados, concedem pontos ao jogador.
- A pontuação aumenta conforme o jogador coleta os itens.

### Câmera

A câmera foi implementada com o nó **`Camera2D`**.

- A câmera é bidimensional.
- Ela acompanha o jogador durante a travessia.
- Os limites da câmera foram configurados para não mostrar áreas fora do cenário.
- Quando o jogador chega ao início ou ao fim da fase, a câmera para nos limites do mapa.

### Interface

A interface acompanha o jogador durante a fase.

- Exibe a quantidade de vidas do jogador.
- Exibe a pontuação obtida com os itens coletados.
- A vida diminui quando o jogador recebe dano.
- A pontuação aumenta quando o jogador coleta itens.

### Elemento instanciado

A cenas de itens, inimigo e player foram definidas como arquivo `.tscn` e instanciada múltiplas vezes na fase.

## Telas do jogo

### Tela inicial

A tela inicial possui:

- Fundo visual.
- Título do jogo.
- Botão de **Play**, feito com uma imagem em um `TextureButton`.
- Efeito de hover, que aumenta levemente o botão quando o mouse passa por cima.
- Ao clicar em Play, o jogo inicia a fase.

### Game Over

A tela de Game Over aparece quando o jogador perde todas as vidas.

Ela contém:

- Mensagem de “Game Over”.
- Nome da autora: **Thais Ávila**.
- Créditos dos recursos de terceiros, quando aplicáveis.
- Botão **Tentar novamente**, que retorna à fase.
- Botão **Menu**, que retorna à tela inicial.
- Efeito de hover nos botões.

### Vitória

Ao chegar ao final da trilha, o jogador alcança a Pedra da Caveira e a fase é concluída.

## Créditos

**Feito por:** Thais Ávila

**Tema:** Travessia da trilha até a Pedra da Caveira, em Itapagé, Ceará.

**Engine:** Godot Engine.

**Recursos de terceiros:**  

Os únicos recursos de terceiros utilizados foram as assets
-   GrafxKid - itch.io (https://grafxkid.itch.io/)
-   Gemini

