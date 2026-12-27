---
name: 3d-asset-pipeline
description: Direct and produce game-ready 3D assets from original concepts through modeling, rigging, engine integration and review. Use for concept-to-game asset planning, Tripo multiview workflows, Blender cleanup and animation, topology audits, Unity or Unreal handoffs, and adapting the pipeline to other engines.
---

# 3D asset production from concept to in-game validation

Start at the requested stage. Use this guide for a single audit, a production decision or an entire asset. Respect the requested scope. For an audit, inspect without saving changes. For a reference request, show the workflow below and explain only the relevant branches.

## Learning resources

- For shading, material handoff, UVs, texture masks or a first custom shader, see [Rendering](Resources/RENDERING.md).
- For motion planning, coaching or reviewing a performance, see [Disney's 12 principles of animation](Resources/ANIMATION.md).

## Establish the brief

Identify the asset's role, emotional intent, signature features, camera distance, interactions, animation extremes, target platform, engine and constraints. Read existing project conventions first. Ask only for missing decisions that materially change the work. If the engine is undecided, keep the master editable and defer target-specific settings.

Keep creative ownership with the director. Prefer an original sketch by the director or a commissioned concept artist for signature designs. Use AI for explorations, matching views, base meshes, repetitive construction and checks. Have a human judge the silhouette, performance and final gameplay shot. When coaching, explain the visible issue, its effect on the experience and one useful hands-on exercise. Leave specialist implementation depth optional.

## Workflow

```mermaid
flowchart TD
 A["Human brief and original concept"] --> B["Approve shape, palette and scale"]
 B --> C{"Modeling route"}
 C -->|Organic or irregular| D["Matching views and generated source mesh"]
 C -->|Precise or modular| E["Direct modeling and blockout"]
 D --> F["Audit geometry and test in context"]
 E --> F
 F --> G{"Deforms?"}
 G -->|Yes| R{"Rig route"}
 R -->|Optional humanoid shortcut| S["Mixamo auto-rig"]
 R -->|Default| T["Build or refine in Blender"]
 S --> H["Test weights and extreme poses"]
 T --> H
 H -->|Pinching| F
 H -->|Pass| I["Finalize UVs and surfaces"]
 G -->|No| I
 I --> J["Assemble and choose motion source"]
 J -->|Mixamo clip| V["Adapt and polish in Blender"]
 J -->|Signature performance| W["Animate in Blender"]
 V --> K
 W --> K
 J -->|Static or engine driven| K["Preserve editable master"]
 K --> L{"Target engine"}
 L --> M["Unity integration"]
 L --> N["Unreal integration"]
 L --> O["Other target profile"]
 M --> P["Validate in gameplay and profile a build"]
 N --> P
 O --> P
 P -->|Source defect| F
 P -->|Import defect| L
 P -->|Accepted| Q["Record approval and handoff"]
```

## Shared production steps

1. Compare designs at actual screen size. Record what must survive the conversion to 3D and what can be deferred. For multiview, use human turnarounds, ChatGPT image generation or Tripo Agentic Canvas. Match neutral pose, lens, scale and colors across front, back and both sides. Check asymmetric marks from the character's perspective. Add top or detail views when useful.

2. Preserve the first successful generated model and textures. Compare automated remeshing, UV and baking variants on copies. For precise forms, construct directly with primitives, curves, mirrors and bevels. Keep mechanical pivots independent. Test related assets together before polishing.

3. Inspect solid, wireframe and textured views. Check units, axes, pivots, normals, loose parts, non-manifold edges, intersections and hidden faces. For duplicate audits, report the tolerance, coordinate space, rest or evaluated state and counts per mesh. Separate coincident points on different objects from internal duplicates. Never infer a complete mesh health check from one test.

4. Place quad loops along bending surfaces. Retain efficient triangles where stable. Triangulation controls face splitting. Decimation reduces geometry and needs a measured reason. Check the silhouette after both. Test a provisional rig before final UVs. Diagnose pinching through rest shape, pivot, weights and edge flow. Repeat extreme poses under directional light.

5. Check UV distortion, padding, intentional overlap and texel density. Paint markings into base color. Model details that change silhouette or move independently. Bake detail onto revised geometry when needed. Verify saved images and material assignments after reopening. Keep editable source textures separate from engine compression and channel packing.

6. Assemble props and characters at intended scale. Identify the authoritative source for each component. Synchronize independent copies deliberately. Author performance in clips and responsive movement in gameplay code. Assign each transform one owner. Check loop pose and velocity, reaction timing, state swaps, interruption and reset.

## Rigging and animation choices

Use Blender as the default for rigging, animation and final polish. Keep a working rig. Skip skinning for rigid parts that can rotate around a pivot. Use Mixamo only when it saves time on a humanoid rig or common motion. No additional rigging tools are required.

- In Blender, practice posing, keyframe timing and small weight corrections. Use custom controls where the performance depends on unusual anatomy or precise contact with a prop.

- For a standard humanoid, try Mixamo auto-rigging if the character needs a skeleton. For a quick walk, run or idle, test one Mixamo clip first. Retarget to an existing rig if needed. If cleanup outweighs the time saved, return to Blender.

- Verify usage rights for any downloaded clip. Check weight shifts, foot sliding, hand contact, loop seams and the most demanding gameplay pose in the target engine.

- Coach the director to identify the moment, describe the visible problem and specify what a successful correction looks like. For example, “At the peak of the turn, the hand slips off the handle. Keep the grip planted while the shoulder follows through.” Let the specialist choose the rigging technique.

## Engine handoff

Select only the relevant profile. Inspect the project's engine version, renderer, importer and a working neighboring asset. Verify version-sensitive settings against official documentation before prescribing exact options. Keep generated originals, editable masters and per-target exports distinct. Avoid baking a scene-specific placement offset into a reusable master.

**Unity.** Follow project scale and axis conventions. Test a representative FBX or established interchange format. Verify rig type, root motion, clip boundaries and loop settings. Import textures with appropriate color spaces and remap native materials. Put reusable behavior and collision on the prefab root, with visual offsets on a child where useful. Check scene references after instantiation. Choose direct state playback for simple reactions or Animator transitions for blends. Exercise actual gameplay events.

**Unreal Engine.** Treat this as a starting profile until verified in the project. Choose Static Mesh for rigid geometry or Skeletal Mesh for skinned assets. Confirm dimensions with a known reference, skeleton compatibility, root orientation, material slots, collision and animation sequences. Choose actor components or a Blueprint for assembly. Use an Animation Blueprint or direct playback according to the behavior. Check imported tangent space, normal maps and packed texture channels. Validate in a level and a packaged build.

**Other engines.** Derive a profile from one known-good asset. Record supported interchange format, units, forward and up axes, pivot, skin limits, clip conventions, material channels, texture color space, reusable scene object, collision, animation control and profiling tools. Round-trip one small example before batch export. Keep new engine rules in this section or a dedicated reference as they grow.

## Acceptance and handoff

Compare identical camera, pose, exposure and environment across lighting experiments. Judge readability, signature colors, contact shadows and motion at gameplay distance. Check relevant entry, interruption, pause, recovery and reset paths. Profile representative hardware for frame time, draw calls, rendered vertices, skinning, texture memory and overdraw. Report any untested conditions.

Conclude with the approved reference, source and export locations, engine object, animation clips, tests performed, unresolved risks and next creative decision. Distinguish observed results from proposals.

## Example only

For a rider and vehicle, compare a generated organic base with a directly modeled mechanical assembly. Test the seated pose before final textures. Paint insignia into base color and keep rotating parts separate. Verify seat contact, hand placement and camera readability in the target engine.