# 🎮 Cluster3D: Modern 3D Voxel Game Development Toolkit & Engine

> **A 100% Pure Cluster Language 3D voxel game engine and development toolkit**, delivering high-performance spatial world building, .cl3d/.clcity city creation, AI level design, and native glTF/OBJ export for Blender.

[![Pure Cluster](https://img.shields.io/badge/Language-Pure%20Cluster%20(.cl)-6366f1.svg)](https://github.com/cluster-lang)
[![Subsystems](https://img.shields.io/badge/Subsystems-12%20%2F%2012%20Complete-10b981.svg)](https://github.com/cluster-lang)
[![Tests Passing](https://img.shields.io/badge/Unit%20Tests-133%20%2F%20133%20Passing-10b981.svg)](https://github.com/cluster-lang)
[![Zero C-ABI](https://img.shields.io/badge/Foreign%20Bridges-Zero%20(Pure)-0ea5e9.svg)](https://github.com/cluster-lang)
[![License: CCFL-2.0](https://img.shields.io/badge/License-CCFL--2.0-blue.svg)](LICENSE)

---

## 🌟 Overview

`cluster3d` is a complete, native 3D voxel game engine and world-building toolkit written from scratch in pure **Cluster Language**. It delivers a high-performance voxel world architecture with zero external foreign bridges (`cl-bindgen`), zero C/C++ runtime dependencies, and zero interpreter glue.

Every single subsystem—spatial mathematics, 3D DDA raycasting, AABB continuous collisions, octree-stride chunk management, procedural heightmap terrain generation, daylight and torchlight flood propagation, item containers, 3x3 recipe crafting, server-client binary networking, entity management, and user interfaces—is authored directly in pure `.cl`.

---

## 🏗️ Engine Subsystems (12 / 12 Complete)

The engine comprises 332 pure Cluster modules organized across 12 core subsystems:

| # | Subsystem | Module Count | Responsibilities |
|---|-----------|:------------:|------------------|
| 1 | **`src/util/`** | 20 modules | Fast string builders, serialization, PRNG LCG, bitwise math, hashing, timers |
| 2 | **`src/threading/`** | 7 modules | Lock-free queues, atomic thread scheduling, worker pools, concurrency primitives |
| 3 | **`src/content/`** | 5 modules | Mod configuration, mod loaders, dependency graphs, content pipelines |
| 4 | **`src/database/`** | 9 modules | Auth DB, ban DB, world chunk persistence, key-value storage backends |
| 5 | **`src/network/`** | 14 modules | UDP binary packet framing, reliability layers, connection state machines, routing |
| 6 | **`src/mapgen/`** | 17 modules | Multi-octave Perlin noise, v6/v7 procedural terrain, 3D caves, biome scattering |
| 7 | **`src/server/`** | 14 modules | Dedicated server tick loop (20 TPS), active object sync, player sessions |
| 8 | **`src/gui/`** | 32 modules | Formspec parser, 9-slot hotbars, HUD rendering, layout engines, style rules |
| 9 | **`src/client/`** | 53 modules | Camera matrices, input event handling, client-side block prediction, HUD |
| 10 | **`src/script/`** | 54 modules | Lua-compatible script execution context, sandboxed event callbacks |
| 11 | **`src/` (root)** | 41 modules | Engine entrypoint, `ServerMap`, `VoxelManipulator`, `Collision`, `Raycast`, `ItemDef` |
| 12 | **`src/unittest/`** | 43 modules | Full regression test suite covering all engine subsystems |

---

## ⚡ Quick Start & Running

### 1. Launch the Engine Core
To compile and execute the core engine bootstrap:
```bash
cl run src/main.cl
```
Output:
```text
Finished build [-O3] target(s)
==================================================
Cluster3D 1.0.0-pure-cluster (cluster-pure-native-2026)
Pure Cluster Language Voxel Engine Bootstrap
==================================================
Engine initialized and ticked 2 steps cleanly.
Uptime: 0.1s
```

### 2. Run Comprehensive Engine Verification
To execute the root subsystem test suite (50+ integration assertions):
```bash
cl run src/test_engine.cl
```

### 3. Run the Full Unit Test Suite (133/133 Passing)
To run every unit test across all 12 subsystems:
```bash
cl run src/unittest/run_all_unittests.cl
```

---

## 🏙️ Semantic Blueprint Format (`.clcity` / `.cl3d`)

Cluster3D introduces the semantic, declarative **`.clcity`** and **`.cl3d`** blueprint formats for procedurally generating entire urban metropolitan landscapes and intricate architecture with minimal file footprints (1 KB to 3 KB) — eliminating heavy multi-megabyte binary chunk blobs.

* **Full Syntax & Generation Guide:** [`chapter/how-to-build.md`](chapter/how-to-build.md)
* **Prebuilt Blueprint Worlds:**
  * `worlds/cities/earth_metropolis.clcity`: 38-story Apex Tower, 4-lane avenues, elevated monorail, suspension bridge over Thames, Victorian townhouses, street furniture.
  * `worlds/cities/london_city.clcity`: City of London, monumental St Paul's Cathedral with 37m dome spire, Blackfriars Bridge, and river embankment.
  * `worlds/cities/sofia_building.clcity`: Sofia National High School of Applied Arts architectural complex.

---

## 🌐 Interactive 3D WebGL Sandbox

An interactive 3D WebGL test harness is built into the engine:
* **Server Entrypoint:** `src/local_test_server.cl`
* **WebGL Client:** `src/web_client.html`
* **Features:**
  * 3D voxel rendering with first-person Pointer Lock controls (`WASD` + Mouse)
  * Real-time block digging (Left click) and voxel placement (Right click)
  * 9-slot interactive inventory hotbar (keys `1` through `9`)
  * Dynamic day/night cycle, atmospheric fog, and directional voxel lighting
  * Live HUD metrics: client FPS, server TPS, player position, current biome
  * In-game command terminal (`T` or `/` for `/status`, `/tp`, `/clear`)

To run the interactive test server:
```bash
cl run src/local_test_server.cl
```
Then navigate your browser to `http://localhost:8080`.

---

## 📄 License & Attribution

* **License:** Cluster Community & Fair-Source License (CCFL v2.0)
* **Author / Copyright Stewardship:** Mohammad Zaid (`zk-mohammad <zk-mohammad@proton.me>`)
* **Organization:** [Cluster Language Organization](https://github.com/cluster-lang)

