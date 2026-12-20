# Low-Poly Village

A procedurally generated 3D low-poly village scene built with Godot 4.6. Walk around and explore a charming village with 17 buildings, trees, fences, and roads — all created at runtime using CSG nodes and GDScript.

## Screenshots

> Open the project in Godot and press F5 to see the village.

## Features

- **Procedural generation** — the entire village is built from code, no imported 3D models needed
- **17 buildings** — houses, large houses, shops with awnings, a barn, a church with bell tower, a well, and a watchtower
- **Environment** — 30 low-poly trees, perimeter fences, road network, green ground plane
- **First-person exploration** — walk around the village with WASD + mouse look
- **Procedural audio** — footstep sounds synthesized at runtime, no audio files required
- **Collision** — buildings and ground have collision so you can't walk through walls

## Controls

| Key | Action |
|---|---|
| W / ↑ | Move forward |
| S / ↓ | Move backward |
| A / ← | Strafe left |
| D / → | Strafe right |
| Space | Jump |
| Shift | Sprint |
| Esc | Release mouse cursor |
| Click | Recapture mouse |

## Project Structure

```
project.godot          # Godot project config
village.tscn           # Main scene (light, sky, environment)
village_generator.gd   # Procedural village builder
player.gd              # First-person character controller
```

## Requirements

- [Godot 4.6](https://godotengine.org/) (Forward+ renderer)

## Getting Started

1. Clone this repository
2. Open `project.godot` with Godot 4.6
3. Press F5 to run

---

> **License notice (2026-12-20):** this repository is licensed under the **MIT + NO CLAUDE License (MITNC-1.0)** — see [LICENSE](LICENSE). It supersedes earlier license statements in this README. Third-party components keep their original licenses. Upstream license: https://github.com/the-shop/mitnc
