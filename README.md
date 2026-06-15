Voici un **descriptif technique de départ** pour le prototype **Pure**.

# Prototype technique — Pure

## Intention du prototype

**Pure** est un prototype de jeu 2.5D en pixel art isométrique développé avec **Godot**.
L’objectif initial n’est pas de créer un jeu complet, mais de valider les fondations techniques principales :

```text
- rendu isométrique 2D
- déplacement du joueur sur une grille logique X/Y
- gestion d’une hauteur Z simulée
- tri visuel devant / derrière les objets
- premiers reliefs simples
- base propre pour ajouter eau, interactions et décors
```

Le jeu sera rendu en **2D**, mais les objets importants seront gérés avec des coordonnées logiques en **X, Y, Z**.

---

# Direction technique

## Type de vue

Le prototype utilisera une **vue isométrique pixel art**.

La carte ne sera pas une vue top-down classique.
Le monde sera construit sur une grille logique où chaque case représente une tuile au sol.

```text
X = axe logique vers bas-droite
Y = axe logique vers bas-gauche
Z = hauteur / élévation
```

Chaque position logique sera convertie en position écran.

---

# Taille des tuiles

Pour commencer, on part sur des tuiles simples :

```text
Tuile de sol : 32 x 16 px
Hauteur visuelle d’un niveau : 12 px
```

Ces valeurs sont adaptées pour un prototype lisible et rapide à produire.

```gdscript
const TILE_WIDTH := 32
const TILE_HEIGHT := 16
const HEIGHT_STEP := 12
```

Cela permet d’obtenir une esthétique isométrique compacte, proche d’un rendu pixel art rétro.

---

# Projection isométrique

Chaque objet possède une position logique :

```gdscript
var world_position := Vector3(x, y, z)
```

Puis cette position est projetée à l’écran :

```gdscript
func world_to_screen(pos: Vector3) -> Vector2:
	return Vector2(
		(pos.x - pos.y) * TILE_WIDTH / 2,
		(pos.x + pos.y) * TILE_HEIGHT / 2 - pos.z * HEIGHT_STEP
	)
```

Exemple :

```text
Vector3(0, 0, 0) = origine de la map
Vector3(1, 0, 0) = une case vers bas-droite
Vector3(0, 1, 0) = une case vers bas-gauche
Vector3(2, 2, 1) = une case plus haute visuellement
```

---

# Structure de scène recommandée

Pour le prototype, la scène principale pourrait être organisée ainsi :

```text
PureWorld
├── Camera2D
├── GroundRenderer
├── Sortables
│   ├── Player
│   ├── Tree
│   ├── Rock
│   └── Cube
├── Effects
└── UI
```

## Rôle des nœuds

### `GroundRenderer`

Responsable de dessiner les tuiles de sol.

Au début, il peut simplement générer une grille 10x10 ou 20x20 avec des sprites.

### `Sortables`

Contient tous les objets qui doivent être triés visuellement :

```text
- joueur
- arbres
- rochers
- coffres
- PNJ
- objets interactifs
- éléments hauts
```

Tous ces objets doivent avoir une **origine au sol**, c’est-à-dire que leur position correspond à leur point de contact avec le sol.

### `Player`

Le joueur se déplace sur les axes logiques X/Y, pas directement en pixels écran.

### `Effects`

Contiendra plus tard :

```text
- particules d’eau
- poussière
- ombres
- effets de pas
- petites animations de terrain
```

---

# Système de tri visuel

Le tri visuel sera une des bases les plus importantes du prototype.

L’idée :

```text
plus un objet est “bas” dans le monde logique,
plus il doit être affiché devant.
```

Une première clé de tri simple :

```gdscript
func get_sort_key() -> float:
	return world_position.x + world_position.y + world_position.z * 0.01
```

Puis le parent `Sortables` peut réordonner les objets :

```gdscript
func sort_objects():
	var objects = get_children()

	objects.sort_custom(func(a, b):
		return a.get_sort_key() < b.get_sort_key()
	)

	for i in objects.size():
		objects[i].z_index = i
```

Cette version sera suffisante pour tester :

```text
- joueur devant un arbre
- joueur derrière un arbre
- joueur devant un rocher
- joueur derrière un cube
- objets à différentes hauteurs
```

Plus tard, le tri pourra être amélioré avec des volumes, des bounding boxes ou des zones de sorting plus précises.

---

# Déplacement du joueur

Le joueur ne devra pas se déplacer directement comme ceci :

```gdscript
position += Vector2(...)
```

Mais plutôt comme ceci :

```gdscript
world_position.x += ...
world_position.y += ...
position = world_to_screen(world_position)
```

Cela permet de garder une logique propre entre :

```text
position logique dans le monde
position visuelle à l’écran
hauteur simulée
tri visuel
collisions futures
```

Le déplacement de base pourra être :

```text
ZQSD / WASD
↑ ↓ ← →
ou manette plus tard
```

En isométrique, les directions écran ne correspondent pas directement aux axes X/Y. Il faudra donc mapper les inputs proprement.

Exemple conceptuel :

```text
haut écran    = X - 1, Y - 1
bas écran     = X + 1, Y + 1
droite écran  = X + 1, Y - 1
gauche écran  = X - 1, Y + 1
```

---

# Gestion du relief

Le prototype doit rapidement tester un relief simple.

Chaque tuile pourra avoir une hauteur :

```text
height = 0
height = 1
height = 2
```

Au début, on peut simplement créer manuellement quelques cases plus hautes :

```text
- sol normal
- petit bloc surélevé
- plateforme
- marche
```

Le joueur pourra plus tard lire la hauteur de la tuile sous lui.

Objectif initial :

```text
Le joueur peut marcher sur une zone haute,
et son sprite est projeté plus haut à l’écran.
```

---

# Eau

L’eau ne sera pas prioritaire dans la toute première étape, mais le système doit être prévu pour l’accueillir.

Une tuile pourra plus tard contenir :

```text
terrain_type = "water"
water_depth = 1
walkable = true
speed_modifier = 0.6
```

Première version envisagée :

```text
- eau peu profonde
- joueur ralenti
- jambes partiellement masquées
- petite animation de vague
```

Pas besoin de système physique complexe au début.

---

# Assets pixel art

Pour le prototype, les assets peuvent être très simples :

```text
- 1 tuile herbe 32x16
- 1 tuile terre 32x16
- 1 tuile eau 32x16
- 1 cube iso
- 1 arbre
- 1 rocher
- 1 personnage temporaire
```

Important : chaque asset triable doit être dessiné avec son **point d’origine au sol**.

Exemple :

```text
Arbre complet : 32x64 ou 48x64
Origine logique : pied du tronc
Sprite décalé vers le haut
```

---

# Objectif du premier prototype jouable

La première version de **Pure** doit permettre ceci :

```text
- afficher une petite carte isométrique
- déplacer un personnage
- passer devant et derrière des objets
- tester quelques hauteurs
- vérifier que le sorting reste cohérent
- poser les bases du monde X/Y/Z
```

Le prototype peut être très petit :

```text
Carte : 10 x 10 tuiles
Objets : 1 arbre, 1 rocher, 3 cubes
Joueur : capsule ou sprite temporaire
Caméra : suit le joueur
Relief : 2 ou 3 cases surélevées
```

---

# Résumé de l’approche

Pour **Pure**, on part sur :

```text
Godot 4
Rendu 2D
Vue isométrique pixel art
Tuiles 32x16
Hauteur Z simulée avec HEIGHT_STEP = 12
Objets en coordonnées logiques X/Y/Z
Projection manuelle vers l’écran
Tri personnalisé par sort_key
Assets avec origine au sol
```

La première mission technique sera donc :

```text
Créer une scène Godot capable d’afficher une grille isométrique,
placer un joueur dessus,
le déplacer en coordonnées X/Y,
et trier correctement les objets autour de lui.
```
