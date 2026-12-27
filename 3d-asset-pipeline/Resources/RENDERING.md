# Rendering a 3D asset

**A shader defines the calculation. A material chooses a shader and supplies settings. UVs tell the shader where to read a texture.** Follow one point on the bolt head through the diagram.

```mermaid
flowchart TD
    F["3D model file"] --> M["Imported mesh"]
    M --> G["Positions and normals"]
    M --> U["UV coordinates"]
    P["Renderable object"] -->|"assigns"| A["Bolt material"]
    T["Painted color texture"] -->|"Base Map"| A
    A -->|"selects shader and supplies tint, maps and smoothness"| S["Shader running on the GPU"]
    G --> S
    U -->|"where to sample"| S
    L["Lights, shadows and camera"] -->|"for lit shading"| S
    S --> O["Color and alpha"]
    O --> B["Depth tests and blending"]
    B --> V["Visible result"]
```

## Follow one point on a triangle

1. **Mesh.** Positions define the triangle. Normals describe which way the surface faces for lighting. A smooth normal can soften a highlight while the silhouette stays angular.
2. **UVs.** Each triangle corner can have a two-dimensional address. The GPU interpolates those addresses across the triangle. UV (0.5, 0.5) typically samples the middle of the image before any tiling or offset. A seam lets adjacent faces use different addresses along a shared edge.
3. **Texture.** The shader samples image data at that address. An albedo or base color map supplies surface color before scene lighting. A material tint often multiplies that sample. White tint preserves the sampled color.
4. **Material.** Imagine a bolt with a painted color texture, white tint and a moderately rough finish. Smoothness affects how concentrated a reflection looks. The light and viewing direction help determine where the highlight appears.
5. **Shader.** A graphics shader is a program running on the GPU. Its vertex stage can transform positions to the camera's view. Its fragment stage can sample textures and calculate color and opacity. A lit shader uses lighting information. An unlit shader can display a tint or image independently of scene lights. Depth and blending rules determine how the result combines with the scene.

## What can you leave out?

| Item | When you need it |
| --- | --- |
| UV guide PNG | A painting template showing the flattened mesh edges. Keep it in the art workspace and hide the guide layer before exporting the painted image. |
| Mesh UV coordinates | Keep them for UV-mapped images like the bolt's albedo. A solid tint or a world-space procedural pattern can work without UVs. Other features such as baked lighting may need their own UV channel. |
| Albedo image | Useful for markings or color variation. For a uniform painted surface, try a material color alone. Check the image for details before removing it. |
| Separate material file | Useful for sharing and tuning a look across objects. A renderer may also use imported, embedded or default materials. |

Interchange formats can carry material slots, surface properties and texture references. Support varies by format and importer. A custom node graph may need to be rebuilt in the target renderer. Imported materials can respond to lighting when they use a lit shader. Keeping material settings separate makes it easier to change the look independently of geometry updates. Verify assignments after reimport.

## How a texture becomes a mask

A **texture** stores sampled data. A **mask** uses values in that data to control where an effect applies and how strongly. In the following white effect textures, alpha carries the shape. A transparent white pixel and an opaque white pixel have the same RGB.

```mermaid
flowchart LR
    A["Glow or glint texture"] --> B["Sample alpha at UV"]
    B --> C["Multiply"]
    D["Object opacity"] --> C
    C --> E["Transparent shader output"]
    F["Tint color"] --> E
    E --> G["Tinted shape with fading edges"]
```

For a simple opacity calculation, multiply texture alpha by tint alpha. At 60% tint opacity, a fully opaque center gives 60%, a half-opaque edge gives 30%, and a transparent corner gives 0%. The same shape can become a warm glow or a cool glow by changing the tint. A feathered image softens the outline. Fading against nearby geometry would require a separate depth calculation.

## First custom shader exercise

On a test surface, use an unlit transparent shader. In a node editor or shader code, follow this simplified calculation for straight alpha blending.

```text
sample = readTexture(mask, uv)
output.rgb = tint.rgb
output.alpha = sample.alpha * tint.alpha
```

For premultiplied alpha blending, multiply the output RGB by the final alpha as well. Match the renderer's blending convention. Change one input at a time.

- Change tint to test color. Swap glow for glint to test shape.
- Add a UV offset before sampling and watch the pattern move across stationary geometry.
- Compare with a lit version under a moving light. Keep exposure and camera fixed.
- If the result is a square, inspect texture alpha, the Alpha connection and surface transparency. If markings stretch, try a checker texture to inspect UVs.

For a custom effect, first decide what changes per mesh, per material, per object and over time. Expose only the controls an artist needs.
