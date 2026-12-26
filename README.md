# RPG-Darkness

A 2D top-down dark-fantasy action RPG built with Godot 4.

## Project structure

```text
RPG-Darkness/
├── project.godot
├── README.md
├── .gitignore
├── docs/                       # Architecture, design decisions and development notes
├── scenes/                     # Godot scenes (.tscn), grouped by gameplay feature
│   ├── main/                   # Application entry point and boot flow
│   ├── world/                  # Maps, rooms and environment scenes
│   ├── player/                 # Player scenes
│   ├── enemies/                # Enemy scenes
│   ├── combat/                 # Projectiles, hitboxes and combat effects
│   └── ui/                     # HUD, menus and inventory screens
├── scripts/                    # GDScript source; keep logic out of scene files
│   ├── core/                   # Shared infrastructure and global services
│   ├── player/                 # Player movement, input and state
│   ├── combat/                 # Damage, attacks and combat rules
│   ├── enemies/                # Enemy AI and behaviour
│   ├── items/                  # Item definitions and equipment logic
│   ├── world/                  # World interactions and level logic
│   ├── ui/                     # UI behaviour
│   └── utilities/              # Small reusable helpers
├── resources/                  # Data-driven .tres resources
│   ├── items/
│   ├── skills/
│   ├── enemies/
│   └── characters/
├── assets/                     # Original art, audio, fonts and imported source files
│   ├── characters/
│   ├── environments/
│   ├── items/
│   ├── effects/
│   ├── ui/
│   ├── audio/
│   └── fonts/
└── tests/                      # Automated tests and test scenes
```

## Organization rules

- **One responsibility per script.** Split movement, combat, inventory, AI and UI into separate scripts.
- **Scenes own composition; scripts own behaviour.** Avoid putting large gameplay logic directly in scene files.
- **Keep data separate from behaviour.** Use custom Resources in `resources/` for item, skill and enemy definitions.
- **Feature-based naming.** Keep a feature's scene, script, resource and tests easy to find; do not create giant catch-all scripts.
- **Use clear names.** Prefer `player_movement.gd`, `damage_receiver.gd` and `inventory_panel.gd` over vague names such as `manager.gd`.
- **Avoid premature global singletons.** Add an Autoload only for genuinely application-wide services.
- **Original 2D assets.** The visual target is a genuinely flat, strict top-down 2D world with custom-made art—not 3D viewed from above, placeholder icons or generic asset packs.
- **Browser first, desktop later.** Keep browser compatibility in mind while retaining the ability to export the same project as a native desktop game.

## Naming conventions

- Files and folders: `snake_case`
- GDScript classes: `PascalCase`
- Variables and functions: `snake_case`
- Constants: `UPPER_SNAKE_CASE`
- Scene and resource names should describe their feature and purpose.

## Development workflow

1. Make a focused change for one feature.
2. Keep scripts, scenes, data and tests in their corresponding folders.
3. Run the project and relevant tests after changes.
4. Commit related changes together with a descriptive message.

The project starts intentionally small. Add folders and systems when a real feature needs them; do not create empty abstractions just for the sake of architecture.
