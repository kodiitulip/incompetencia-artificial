# Trabalho final Inteligencia Computacional Aplicada a Jogos

<https://github.com/kodiitulip/incompetencia-artificial>

Nesse projeto eu Kodie Freitas Sales de matrícula 561525 fiz uma implementação de Maquina de estado Finita e Pathfinding usando A*

Não foram feitos arquivos de testes separados pois todas as funcionabilidades estão sendo testadas na cena [main.tscn]

Pasos:

- Cena começa em um campo fechado por cercas
- [Player] está no canto inferior esquerdo
- [Guarda] começa no canto superior esquerdo em estado [Patrol] caminhando para seu primeiro posto de patrulha
- Sempre que o [Guarda] chega em um de seus postos ele aguarda 5 segundos em [Idle] e depois procura o caminho paraseu proximo posto
- [Player] segue o clique do mouse usando A* pathfinding
- Caso o [Player] chegue muito proximo do [Guarda] ele entra em estado [FollowTarget] e o perseguirá até que o [Player] escape
- Não há condições de perda ou vitória

## Justificativa de Escolhas

*Porque a Godot?*

Resposta curta: Godot Good

Resposta Longa: É a engine de jogos que eu estou mais acostumada; Godot permite Prototipação muito veloz; GDScript é simples de escrever; Renderização, Tilemap, A* já implementadas pela engine.

Alternativas: [Bevy], [Love2D], [Raylib], [Macroquad], ...

[main.tscn]: ./src/scenes/main.tscn
[scripts]: ./src/scripts/
[Guarda]: ./src/scenes/guard/
[Player]: ./src/scenes/player/
[Idle]: ./src/scripts/states/idle.gd
[Patrol]: ./src/scripts/states/patrol.gd
[FollowTarget]: ./src/scripts/states/follow_target.gd

[Bevy]: https://bevy.org
[Love2D]: https://love2d.org
[Raylib]: https://raylib.com
[Macroquad]: https://macroquad.rs

---

> PS:
> O que diabos eu deveria usar de "Engenharia de Software" em um prototipo que fiz em 3 horas no máximo?
> Se eu fosse inventar de usar scrum eu ia demorar 5 dias no minimo.
