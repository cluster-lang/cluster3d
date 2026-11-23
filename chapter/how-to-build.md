# Cluster3D Engine: The Complete Guide to Building Voxel Cities & Game Worlds

> **Author & Contributor:** `zk-mohammad <zk-mohammad@proton.me>`  
> **License:** Cluster Community Free License (CCFL v2.0)  
> **Engine:** Cluster3D Native Voxel Toolkit & Game Development Engine  
> **Backend:** 100% Pure Cluster Language (`.cl`)

---

## 1. Introduction & Architecture Overview

**Cluster3D** is a modern, high-performance 3D voxel game development engine written in **100% Pure Cluster Language**. It bridges procedural voxel world-building, human architectural design, AI-driven generation, and professional 3D pipeline exports (such as Blender, Godot, and Unreal Engine).

```mermaid
flowchart LR
    A["AI Model / Designer"] -->|"Writes Blueprint"| B[".clcity / .cl3d File"]
    B -->|"Parses & Builds"| C["Cluster3D Pure Engine (.cl)"]
    C -->|"Renders 3D Viewport"| D["WebGL Browser Client (Port 8080)"]
    C -->|"Direct Export"| E[".glb / .obj for Blender"]
    C -->|"Document Spec"| F[".cld / .clt Formats"]
```

### Why Pure Cluster City Blueprints?
Traditional voxel formats (like Minecraft's `.mca` Anvil or SQLite databases) require **80 MB to 120 MB** of uncompressed binary chunk data to describe a city. In contrast, Cluster3D's semantic `.clcity` format captures roads, multi-lane avenues, skyscrapers, monorails, bridges, and interior building rooms in **1 to 3 Kilobytes** of clean, human-readable, AI-generatable text.

---

## 2. File Formats in Cluster3D

Cluster3D supports four complementary native formats:

| Extension | Format Name | Primary Purpose | File Size Range |
| :--- | :--- | :--- | :--- |
| **`.clcity`** / **`.cl3d`** | Cluster City Blueprint | Semantic, high-level generative specifications (roads, buildings, vehicles, props). | 1 KB – 5 KB |
| **`.cld`** | Cluster Document | Architectural zoning, district metrics, urban planning guidelines. | 2 KB – 10 KB |
| **`.clt`** | Cluster Table | Tabular database schemas (block registries, material physics, density). | 1 KB – 4 KB |
| **`.cl`** | Pure Cluster Source | Algorithmic, procedural voxel algorithms and dynamic gameplay mechanics. | Source code |
| **`.glb`** / **`.obj`** | 3D Asset Export | Baked polygonal meshes ready for Blender, Godot, Unity, or Unreal Engine. | 1 MB – 15 MB |

---

## 3. The `.clcity` / `.cl3d` Blueprint Syntax Specification

A `.clcity` file is composed of 5 distinct sections:
1. **Header Token (`CLCT`)**
2. **Metadata Token (`META`)**
3. **Transit & Infrastructure Splines (`SPLINE`)**
4. **Architectural Buildings & Zones (`BUILDING`)**
5. **Vehicles & Interactive Props (`PROP`)**
6. **Sparse Voxel Overrides (`DELTA`)**

### 3.1. File Header (`CLCT`)
Every file must start with the `CLCT` header:

```
CLCT <version> <world_name> <planet_type> <theme> <gravity> <atmosphere> <seed> <size_x> <size_y> <size_z>
```

#### Parameter Reference:
* `version` *(int)*: Always `1` for the current engine specification.
* `world_name` *(string)*: Unique identifier without spaces (e.g. `Metropolis_Downtown`, `Neo_Tokyo_2099`).
* `planet_type` *(string)*: Physical environment. Valid options:
  * `earth`: Standard 1.00g gravity (9.81 m/s²), blue sky, water bodies.
  * `mars`: Low 0.38g gravity (3.72 m/s²), thin atmosphere (0.01), red regolith.
  * `moon`: Ultra-low 0.16g gravity (1.62 m/s²), vacuum atmosphere (0.00).
  * `orbital`: Zero gravity (0.00g), deep space backdrop.
* `theme` *(string)*: Visual style (`metropolis`, `cyberpunk`, `space_colony`, `medieval`, `liminal`).
* `gravity` *(float)*: Gravitational acceleration in m/s² (e.g. `9.81`, `3.72`).
* `atmosphere` *(float)*: Atmospheric density factor (`1.0` for Earth, `0.01` for Mars).
* `seed` *(int)*: PRNG seed for procedural details (e.g. `42`, `101`, `2026`).
* `size_x`, `size_y`, `size_z` *(int)*: Voxel grid dimensions (typically `96 40 96` or `128 64 128`).

**Example Header:**
```text
CLCT 1 Neo_Cyber_City earth cyberpunk 9.81 1.00 777 96 48 96
```

---

### 3.2. Metadata Token (`META`)
Defines the component counts for fast memory allocation:

```text
META splines=<count> buildings=<count> props=<count> deltas=<count>
```

---

### 3.3. Transit & Infrastructure Splines (`SPLINE`)
Defines roads, avenues, rails, bridges, and runways that carve through the world:

```text
SPLINE <type> <x1> <z1> <x2> <z2> <y> <width> <lanes> <material_id>
```

#### Spline Types:
* `road`: Urban asphalt street with dashed center markings and curbs.
* `highway`: Multi-lane high-speed expressway.
* `monorail`: Elevated track running on pylons with third-rail power.
* `rail`: Ground train track with wooden ties and iron rails.
* `suspension_bridge`: Bridge with vertical suspension cables and support pylons.
* `runway`: Wide concrete landing strip with threshold markings.
* `tubeway`: Pressurized transit tubes for Mars or orbital bases.

#### Spline Arguments:
* `x1, z1`: Starting coordinate on horizontal plane.
* `x2, z2`: Ending coordinate on horizontal plane.
* `y`: Vertical altitude level (e.g. `1` for ground roads, `8` for elevated monorails).
* `width`: Total horizontal width in blocks (e.g. `4` or `6`).
* `lanes`: Number of traffic lanes.
* `material_id`: Surface Block ID (`11` for asphalt, `3` for concrete, `20` for steel).

**Examples:**
```text
# 5-lane Grand Central Parkway along Z axis
SPLINE road 46 0 50 74 1 5 2 11

# Elevated Monorail at Y=8
SPLINE monorail 2 50 94 51 8 2 1 20

# Suspension Bridge across river
SPLINE suspension_bridge 46 74 50 95 3 5 2 11
```

---

### 3.4. Architectural Buildings & Zones (`BUILDING`)
Generates 3D buildings with exterior walls, floors, sash windows, and enterable hollow interiors:

```text
BUILDING <id> <name> <style> <min_x> <min_z> <width> <depth> <base_y> <floors> <wall_mat> <window_mat> <roof_style> <roof_mat>
```

#### Building Styles:
* `skyscraper`: Multi-story modern office or residential tower.
* `brick_house`: Classic suburban or residential home with pitched roof.
* `townhouse`: Victorian or Georgian terraced rowhouse.
* `biodome`: Geodesic transparent dome with pressurized air interior.
* `launchpad`: Heavy-duty rocket launch complex with flame trench.
* `hab_module`: Cylindrical space habitat pod.
* `civic`: Government building with neoclassical pillars or clocktower.
* `plaza`: Open pedestrian square with decorative paving.
* `hotel`: High-density luxury building with balconies and rooftop amenities.
* `warehouse`: Industrial logistics depot with cargo loading bays.

#### Roof Styles:
* `flat`: Concrete flat utility roof with perimeter parapet.
* `pitched`: Slanted gabled roof using terracotta or shingle blocks.
* `dome`: Hemispherical curved dome.
* `spire`: Stepped needle spire (like Chrysler / Apex towers).
* `helipad`: Reinforced landing pad with painted "H" marking.
* `solar`: Photovoltaic array angle-mounted on rooftop.
* `skybridge`: Enclosed connector spanning to an adjacent building.

**Examples:**
```text
# 36-Floor Apex Skyscraper with Glowing Spire
BUILDING 1 Apex_Tower skyscraper 6 6 13 12 2 36 3 7 spire 13

# 3-Story Victorian Red Brick Townhouse
BUILDING 2 Victorian_Row townhouse 78 6 7 11 2 3 10 7 pitched 15

# Mars Pressurized Geodesic Biodome (Hollow inside for trees and habitats)
BUILDING 3 Ares_Biodome biodome 12 12 14 14 1 1 7 7 dome 7
```

---

### 3.5. Vehicles & Interactive Props (`PROP`)
Places dynamic decorative and functional props into the city:

```text
PROP <id> <prop_type> <x> <y> <z> <yaw_degrees> <scale>
```

#### Prop Types:
* `starship`: Multi-engine interplanetary stainless steel rocket.
* `airplane`: Commercial or private aircraft on airport tarmac.
* `monorail_train`: Multi-car transit train on track.
* `yellow_cab`: Classic city taxi with roof medallion.
* `red_sports_car`: Sleek personal automobile.
* `blue_bus`: Public transit transit coach.
* `silver_suv`: High-clearance passenger vehicle.
* `delivery_van`: Commercial logistics van.
* `rover`: 6-wheel pressurized exploration vehicle.
* `fountain`: Tiered water fountain with dynamic flow.
* `solar_panel`: Dual-axis sun-tracking photovoltaic panel.
* `street_lamp`: Cast-iron lamppost with lantern.

**Examples:**
```text
# SpaceX Starship on Launchpad
PROP 1 starship 36 2 36 0.0 1.0

# Yellow Cab at Grand Central Intersection
PROP 2 yellow_cab 48 1 12 0.0 1.0

# Central Park Tiered Water Fountain
PROP 3 central_fountain 61 2 33 0.0 1.0
```

---

### 3.6. Sparse Voxel Overrides (`DELTA`)
Allows block-by-block manual adjustments for custom signs, antennae, interior furniture, or lighting:

```text
DELTA <x> <y> <z> <block_id>
```

**Example:**
```text
DELTA 12 40 11 13   # Red aviation beacon at top of tower
DELTA 61 24 11 8    # Red accent brick on wall
```

---

## 4. Standard Voxel Block Palette

Cluster3D includes 32 built-in optimized material blocks:

| ID | Name | Category | Hex Color | Solid? | Special Properties |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **0** | Air | Vacuum | `#000000` | No | Completely transparent & passable |
| **1** | Top Grass | Natural | `#4ade80` | Yes | Organic surface cover |
| **2** | Dirt Soil | Natural | `#854d0e` | Yes | Subsurface foundation |
| **3** | Smooth Stone / Concrete | Structural | `#64748b` | Yes | Modern structural slabs & walls |
| **4** | Bedrock Foundation | Structural | `#1e293b` | Yes | Indestructible world barrier |
| **5** | Oak Wood Planks | Architectural | `#d97706` | Yes | Flooring, doors, and timber frames |
| **6** | Foliage / Oak Leaves | Vegetation | `#15803d` | Yes | Trees, bushes, and decorative planters |
| **7** | Clear Glass | Architectural | `#7dd3fc` | Yes | Transparent windowpanes & biodomes |
| **8** | Vibrant Gold / Yellow Cab | Metallic | `#eab308` | Yes | Taxis, trim, and electrical fixtures |
| **9** | Pure White Marble | Architectural | `#f8fafc` | Yes | Civic columns, balustrades, monuments |
| **10** | Red Clay Brick | Architectural | `#b91c1c` | Yes | Townhouses, chimneys, exterior masonry |
| **11** | Road Asphalt | Infrastructure | `#18181b` | Yes | Dark roadway paving |
| **12** | Water / River Thames | Fluid | `#0284c7` | No | Liquid physics, non-solid swimming |
| **13** | Glow Lamp / Lantern | Emissive | `#fef08a` | Yes | High-intensity light source (15 lux) |
| **14** | Dark Slate Stone | Structural | `#334155` | Yes | Curbs, masonry borders, foundations |
| **15** | Terracotta Roof Tile | Architectural | `#ea580c` | Yes | Gabled, pitched, and hip roof tiles |
| **19** | Mars Red Regolith | Planetary | `#9a3412` | Yes | Iron-oxide Martian soil surface |
| **20** | Starship Stainless Steel | Aerospace | `#94a3b8` | Yes | Metallic polished rocket airframe |
| **21** | Thermal Heat Shield | Aerospace | `#0f172a` | Yes | Matte hexagonal ceramic tiles |
| **22** | Solar PV Panel | Energy | `#1e3a8a` | Yes | Dark blue antireflective silicone |
| **23** | Pressurized Hab Wall | Aerospace | `#e2e8f0` | Yes | Insulated airtight habitat panels |
| **31** | Neon Cyan Crystal | Emissive | `#06b6d4` | Yes | Cyberpunk emissive neon sign |
| **32** | Neon Magenta Crystal | Emissive | `#ec4899` | Yes | Cyberpunk neon glow |

---

## 5. Procedural City Generation in Pure Cluster (`.cl`)

Developers can also write procedural generators directly in Cluster Language using engine primitives.

### The Essential Voxel Primitives:
```cluster
// Place a single voxel
setV(x: int, y: int, z: int, id: int) -> void

// Fill a solid 3D bounding box
fillBox(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int, id: int) -> void

// Create an enterable hollow structure (walls only, empty inside)
hollowBox(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int, id: int) -> void
```

### Complete Code Example: Building a Sci-Fi Biodome District
```cluster
import "clcity_format" as city

fn build_scifi_colony_district() -> void:
    // 1. Bedrock base
    city.fillBox(0, 0, 0, 95, 0, 95, 4)

    // 2. Martian ground surface
    city.fillBox(0, 1, 0, 95, 1, 95, 19)

    // 3. Central Pressurized Habitation Dome (40x40 footprint, 20 high)
    // Notice: hollowBox leaves the inside completely open for players to enter!
    city.hollowBox(28, 2, 28, 68, 20, 68, 7) // Glass dome

    // 4. Interior Green Park inside the Dome
    city.fillBox(30, 2, 30, 66, 2, 66, 1)    // Grass floor
    city.fillBox(46, 2, 46, 50, 2, 50, 12)   // Central water pond
    city.setV(48, 3, 48, 13)                 // Glowing park lantern

    // 5. Airlock Access Corridor (West Entrance)
    city.hollowBox(18, 2, 46, 28, 6, 50, 23) // Insulated tunnel
    city.fillBox(18, 2, 46, 18, 5, 50, 14)   // Outer airlock door

    // 6. External Launch Pad for Spacecraft
    city.fillBox(74, 2, 36, 90, 2, 60, 3)    // Concrete blast pad
    city.setV(82, 3, 48, 20)                 // Lander mount
```

---

## 6. How to Use AI Models to Generate `.clcity` Code

You can instruct any frontier AI model (Claude, Gemini, GPT-4) to act as a **Cluster3D Urban Architect**. Simply provide the following prompt:

````markdown
You are an expert 3D Level Designer and Urban Architect for the Cluster3D Voxel Engine.
Your task is to generate a complete, valid .clcity blueprint specification based on the user's requirements.

Format Rules:
1. Output ONLY the raw .clcity blueprint inside a code block.
2. Must begin with a valid CLCT header line.
3. Include META token with correct counts.
4. Define SPLINE lines for all roads, monorails, or transit routes.
5. Define BUILDING lines with appropriate styles, floors, and dimensions.
6. Place PROP vehicles and decorations to bring the city to life.
7. Use the standard Block IDs:
   - 1: Grass, 3: Stone/Concrete, 4: Bedrock, 5: Wood, 6: Foliage, 7: Glass
   - 10: Red Brick, 11: Asphalt Road, 12: Water, 13: Glow Lamp, 15: Roof Tile
   - 19: Mars Regolith, 20: Steel, 22: Solar Panel, 31: Neon Cyan

User Request: "Generate a futuristic Coastal Cyberpunk Marina with water canals, neon high-rises, and boat docks."
````

---

## 7. Interactive Testing & Blender Export

### Step 1: Run the Interactive Local Sandbox
Start the native Cluster test server:
```bash
cd /media/alamgir-zk/debian13-hdd/alamgir-zk/zk-company/CLUSTER-GAME/cluster3d
./local_test_server
```
Open **http://localhost:8080** in any modern web browser.

### Step 2: Controls in 3D Viewport
* **Look Around:** Click and drag anywhere with your mouse (like Blender / Unity).
* **Walk & Fly:** Use **`W, A, S, D`** or **Arrow Keys** (Up, Down, Left, Right).
* **Fly Up / Down:** **`Space`** to rise, **`Shift`** or **`C`** to descend.
* **First-Person Pointer Lock:** Press **`F`** to lock the crosshair; press **`ESC`** to release.
* **Build & Delete:** Click on any highlighted face to place or remove blocks.
* **Ghost / Noclip Mode:** Press **`G`** to toggle Ghost mode (pass through walls to inspect hollow dome interiors).
* **Worlds Menu:** Press **`M`** to switch between pre-built cities.

### Step 3: Exporting directly to Blender 3D
In the web interface (or by typing `/export` in the console):
1. Click **`📦 Export .GLB (Blender)`**.
2. A ready-to-render `.glb` binary file containing the complete city mesh with materials will download instantly.
3. Open **Blender 3D** $\rightarrow$ `File` $\rightarrow$ `Import` $\rightarrow$ `glTF 2.0 (.glb)`.
4. Your procedurally generated city opens with materials, glass transparency, and vertex colors fully intact for photorealistic rendering and animation!
