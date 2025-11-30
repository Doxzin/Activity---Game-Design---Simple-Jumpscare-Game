# Terror Game - Jogo de Terror com 3 Níveis

## Descrição
Um jogo de terror com 3 níveis de dificuldade progressiva onde você precisa coletar chaves enquanto foge de inimigos perseguidores.

## Como Jogar
- **WASD** ou **Setas do teclado**: Mover o personagem
- **Objetivo**: Coletar todas as chaves e chegar até a porta para avançar de nível
- **Cuidado**: Se um inimigo te pegar, você verá um jumpscare e o nível reinicia!

## Níveis

### Nível 1 - Iniciante
- **Chaves**: 3
- **Inimigos**: 1 (velocidade normal)
- **Dificuldade**: Fácil

### Nível 2 - Intermediário
- **Chaves**: 4
- **Inimigos**: 2 (velocidade aumentada em 30%)
- **Dificuldade**: Média

### Nível 3 - Final
- **Chaves**: 5
- **Inimigos**: 3 (velocidade aumentada em 50%)
- **Dificuldade**: Difícil
- Ao completar, você vence o jogo!

## Estrutura do Projeto

```
terror_game/
├── assets/
│   └── sprites/          # Sprites do jogo
│       ├── player.png    # Sprite do jogador (SEU SPRITE)
│       ├── enemy.png     # Sprite do inimigo (SEU SPRITE)
│       ├── key.png       # Sprite da chave (SEU SPRITE)
│       ├── door.png      # Sprite da porta (SEU SPRITE)
│       └── jumpscare.jpg # Imagem do jumpscare (SEU SPRITE)
├── scenes/               # Cenas do jogo
│   ├── main.tscn        # Nível 1
│   ├── level2.tscn      # Nível 2
│   ├── level3.tscn      # Nível 3
│   ├── player.tscn      # Cena do jogador
│   ├── enemy.tscn       # Cena do inimigo
│   ├── key.tscn         # Cena da chave
│   ├── door.tscn        # Cena da porta
│   └── victory.tscn     # Tela de vitória
└── scripts/              # Scripts GDScript
    ├── main.gd          # Script principal
    ├── player.gd        # Lógica do jogador
    ├── enemy.gd         # IA do inimigo
    ├── key.gd           # Lógica da chave
    └── door.gd          # Lógica da porta
```

## Seus Sprites Já Estão Configurados! ✅

O projeto já está usando os sprites que você forneceu:
- ✅ Personagem do jogador
- ✅ Inimigo assustador
- ✅ Chave prateada
- ✅ Porta de madeira
- ✅ Jumpscare aterrorizante

## Personalizações Possíveis

### Velocidades
No arquivo `scripts/player.gd`, linha 3:
```gdscript
const SPEED = 200.0  # Aumente para jogador mais rápido
```

No arquivo `scripts/enemy.gd`, linha 3:
```gdscript
const BASE_SPEED = 120.0  # Velocidade base dos inimigos
```

### Dificuldade dos Níveis
Nas cenas `level2.tscn` e `level3.tscn`, cada inimigo tem um multiplicador de velocidade:
- Nível 1: 1.0 (velocidade normal)
- Nível 2: 1.3 (30% mais rápido)
- Nível 3: 1.5 (50% mais rápido)

### Adicionar Mais Chaves
Abra qualquer cena de nível no editor do Godot e adicione mais instâncias da cena `key.tscn`. O sistema conta automaticamente quantas chaves existem!

### Duração do Jumpscare
No arquivo `scripts/main.gd`, linha 38:
```gdscript
await get_tree().create_timer(2.0).timeout  # Altere 2.0 para mais ou menos segundos
```

## Como Modificar os Níveis

1. Abra o projeto no Godot 4.3 ou superior
2. Navegue até `scenes/` e abra qualquer nível (main.tscn, level2.tscn, level3.tscn)
3. Arraste objetos para reposicioná-los
4. Adicione mais chaves ou inimigos duplicando os existentes
5. Ajuste as propriedades dos inimigos no Inspector

## Adicionar Mais Níveis

Para criar um nível 4:
1. Duplique `scenes/level3.tscn` e renomeie para `level4.tscn`
2. Modifique as posições dos objetos e adicione mais inimigos/chaves
3. No nó raiz "Main", altere os metadados:
   - `level_number`: 4
   - `next_level`: "res://scenes/victory.tscn" (ou level5.tscn)
4. Em `level3.tscn`, altere o `next_level` para apontar para `level4.tscn`

## Requisitos
- Godot 4.3 ou superior
- Sistema operacional: Windows, Linux ou macOS

## Dicas de Gameplay
- No Nível 1, aprenda os controles e o padrão de movimento do inimigo
- No Nível 2, planeje sua rota para pegar as chaves evitando os 2 inimigos
- No Nível 3, seja estratégico! Com 3 inimigos rápidos, você precisa de timing perfeito

## Créditos
Projeto criado como jogo de terror com progressão de dificuldade.
Sprites personalizados fornecidos pelo criador.

## Licença
Livre para uso pessoal e educacional.
