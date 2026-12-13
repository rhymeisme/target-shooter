Features Built

• First-Person Movement & Camera Look: Responsive CharacterBody3D movement (WASD + Jump) with mouse-captured camera rotation.
• Hitscan Shooting System: Instant-hit shooting using a RayCast3D projected from the center of the camera, paired with randomized pitch audio feedback.
• Procedural Target Spawning: Uses randf_range() and Vector3 coordinates to dynamically instantiate targets across the arena at the start of every run.
• Game Loop & Stopwatch Timer: Real-time frame-accurate timer (delta) that tracks completion speed, detects when the "targets" group is cleared, and supports instant scene reloading (R).
• Responsive UI: Centered crosshair and win-state overlays built with CanvasLayer and CenterContainer nodes.

Controls

• W / A / S / D: Move
• Mouse: Aim / Look around
• Left Click: Shoot
• Spacebar: Jump
• R: Restart level

Tech Stack

• Engine: Godot 4.x
• Language: GDScript
• Platform: HTML5 / Web (Itch.io)

What I Learned

Building this project helped me transition from 2D to 3D game development, specifically working with 3D coordinate spaces (Vector3), collision layers/masks, raycasting, and managing node groups for win conditions.