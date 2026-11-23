# 🧱 Cluster3D Modular Block Specification Architecture

This folder contains modular 3D block definitions for the **Cluster3D Game Engine**. Developers and AI models can generate, customize, and add unlimited new blocks with custom colors, PBR material properties, physical solidity, transparency, and light emission.

---

## 📋 Block Definition Schema

Every block is defined as a clean JSON specification matching the following structure:

```json
{
  "id": 101,
  "name": "Neon Cyan Crystal",
  "category": "emissive",
  "colors": {
    "top": [0.06, 0.85, 0.95],
    "side": [0.05, 0.75, 0.88],
    "bottom": [0.04, 0.65, 0.78],
    "hex": "#06d6a0"
  },
  "physics": {
    "is_solid": true,
    "is_transparent": false,
    "light_emission": 15,
    "friction": 0.6
  },
  "pbr_material": {
    "roughness": 0.15,
    "metallic": 0.1,
    "transmission": 0.0,
    "emissive_intensity": 1.0
  },
  "description": "High-intensity cyan crystalline energy block used in sci-fi structures and street illumination."
}
```

---

## 🤖 Instructions for AI Block Creators

When an AI model generates new blocks:
1. **Choose a Unique ID:** Standard engine IDs 1–30 are reserved for core biomes and city presets. Custom AI/user blocks start from ID `31` upwards.
2. **Define Colors:** Provide normalized RGB floats `[0.0, 1.0]` for `top`, `side`, and `bottom` faces to ensure natural directional lighting and depth.
3. **Set PBR Material:**
   * **Metals (Gold, Steel, Copper):** `metallic: 0.8 - 1.0`, `roughness: 0.1 - 0.3`.
   * **Glass / Crystals:** `is_transparent: true`, `transmission: 0.8 - 1.0`, `roughness: 0.05`.
   * **Lamps / Neons:** `light_emission: 10 - 15`, `emissive_intensity: 1.0`.
   * **Stone / Concrete:** `metallic: 0.0`, `roughness: 0.8 - 0.95`.
4. **Instant Runtime Loading:** Any `.json` placed in this directory can be imported directly into `.cl3d` worlds and exported seamlessly to `.glb` for Blender.
