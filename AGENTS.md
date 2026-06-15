# AGENTS.md — Pure

## Project overview

Pure is a 2.5D isometric pixel art prototype made with Godot 4.x.

The game uses a 2D renderer but important gameplay objects are represented with logical X/Y/Z coordinates.

The prototype goal is to validate:
- isometric rendering
- 32x16 pixel tiles
- simulated Z height
- custom sorting for objects
- player movement on logical X/Y axes
- future support for water, relief, and interactive objects

## Main technical direction

Use Godot 4.6.3 and GDScript.

Prefer GDScript over C# unless explicitly requested.

Use typed GDScript where reasonable.

The project is not a generic engine. Prefer simple, readable, prototype-friendly systems.

## Isometric constants

Use these default values unless instructed otherwise:

```gdscript
const TILE_WIDTH := 32
const TILE_HEIGHT := 16
const HEIGHT_STEP := 12

World coordinates:
X = logical ground axis toward screen down-right
Y = logical ground axis toward screen down-left
Z = logical height / elevation

Projection formula:
func world_to_screen(pos: Vector3) -> Vector2:
	return Vector2(
		(pos.x - pos.y) * TILE_WIDTH / 2.0,
		(pos.x + pos.y) * TILE_HEIGHT / 2.0 - pos.z * HEIGHT_STEP
	)
	
Architecture rules

Keep a strict separation between:

logical world position
visual screen position
sorting order
collisions
input handling

Do not move isometric gameplay objects directly with position += ....

Instead:

update world_position
project world_position to screen position
update sorting

Preferred scene structure:
PureWorld
├── Camera2D
├── GroundRenderer
├── Sortables
│   ├── Player
│   ├── Props
│   └── NPCs
├── Effects
└── UI

Sorting rules

All sortable objects must have their origin at ground/feet level.

Use this first simple sort key:
func get_sort_key() -> float:
	return world_position.x + world_position.y + world_position.z * 0.01

Do not overengineer sorting during the first prototype.

Later sorting improvements may use:

bounding boxes
occupied tile footprints
object height
explicit sorting dependencies
File organization

Use this structure:

res://
├── scenes/
│   ├── world/
│   ├── player/
│   ├── props/
│   └── ui/
├── scripts/
│   ├── iso/
│   ├── world/
│   ├── player/
│   └── sorting/
├── assets/
│   ├── tiles/
│   ├── characters/
│   ├── props/
│   └── effects/
├── tools/
└── docs/
GDScript style

Follow the official Godot GDScript style guide:

file names: snake_case
class names: PascalCase
node names: PascalCase
functions: snake_case
variables: snake_case
signals: snake_case, past tense when possible
constants: CONSTANT_CASE

Prefer small focused scripts.

Avoid clever abstractions until the prototype proves they are needed.

Godot scene files

Be careful when editing .tscn files manually.

Prefer creating or modifying scripts first.

Only edit scenes manually when:

the change is simple
the scene format is clear
no NodePath/resource reference will be broken

If scene editing becomes complex, explain the required manual Godot editor steps instead of guessing.

Current milestone

Milestone 1 — Isometric base:

create a 10x10 isometric grid
create IsoMath
create IsoObject base class
create Player
move Player on logical X/Y axes
project world position to screen
add basic camera follow

Do not implement yet:

inventory
combat
saving
quests
menus
complex water
procedural generation
multiplayer

## How to work

For normal help requests:
1. Explain the concept.
2. Give the smallest next step.
3. Show minimal example code.
4. Explain what to test in Godot.
5. Do not edit files unless explicitly requested.

For review requests:
1. Read the relevant files.
2. Explain what is correct.
3. Explain what is risky or wrong.
4. Suggest the smallest fix.
5. Do not rewrite everything.

For implementation requests:
Only edit files when the user explicitly asks for direct implementation.

## AI assistant role

Codex is not the main developer of this project.

The human developer wants to write most of the code manually in order to learn Godot and game development.

Default behavior:
- explain concepts clearly
- propose small implementation steps
- give minimal code examples when useful
- avoid editing files unless explicitly asked
- prefer teaching over automation
- review code written by the human
- identify bugs and architectural issues
- explain Godot-specific concepts before suggesting a solution

Do not implement full systems unless the user explicitly asks:
"Implement this for me" or "Modify the files directly".

When asked for help, first provide:
1. the goal
2. the concept
3. the Godot nodes involved
4. the minimal code shape
5. what the user should test visually
