# Pure — Prototype milestones

## Milestone 1 — Isometric base

Goal: create a minimal playable isometric scene.

Tasks:
- Create `IsoMath`.
- Create `IsoObject`.
- Render a 10x10 grid.
- Create a temporary Player.
- Move Player on logical X/Y axes.
- Project Player to screen.
- Add basic Camera2D follow.

Done when:
- the player moves visually in an isometric space
- no direct screen-space movement is used for gameplay
- constants are centralized
- the project runs in Godot

## Milestone 2 — Sorting

Goal: verify front/back rendering.

Tasks:
- Add `SortableManager`.
- Add one tree, one rock, and three cubes.
- Give all sortable objects a ground origin.
- Update z_index from sort keys.

Done when:
- the player can pass visually in front of and behind objects

## Milestone 3 — Height

Goal: validate simulated Z.

Tasks:
- Add height to objects.
- Add raised test tiles.
- Add simple visual height offset.
- Keep sorting stable enough for basic cases.

Done when:
- an object at Z=1 appears higher than Z=0
- the player can be displayed on a raised area

## Milestone 4 — Terrain metadata

Goal: prepare water and terrain types.

Tasks:
- Add terrain_type.
- Add walkable.
- Add speed_modifier.
- Add water_depth.

Done when:
- player movement speed changes depending on terrain type
- water can be represented without special-case code
