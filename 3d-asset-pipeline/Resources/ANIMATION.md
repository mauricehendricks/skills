# The 12 principles of animation

These principles apply to both 2D and 3D animation. A viewer sees a sequence of images. The spacing of the poses, the clarity of their silhouettes and the rhythm of the changes shape how the movement feels. In drawn animation you control these through drawings and their exposure. In 3D you can adjust poses, keyframes and interpolation, then judge the result through the camera.

## Reading movement

| Principle | What to look for |
| --- | --- |
| 1. Squash and stretch | A change of shape can suggest flexibility, weight or speed. For a sense of constant volume, widen a form as it compresses and narrow it as it lengthens. |
| 2. Anticipation | A preparatory action directs attention and makes the next movement easier to follow. A slight shift of weight can signal a change of direction. |
| 3. Staging | Composition, contrast, silhouette and timing guide attention. Can a viewer identify the main action at a glance? |
| 4. Straight ahead action and pose to pose | Work forward one image at a time to discover motion, or establish key poses first and fill the intervals. Combine the approaches when a planned action needs spontaneous detail. |
| 5. Follow through and overlapping action | Follow through lets parts continue moving after the main mass stops. Overlap lets different parts start, change direction and stop at different times. |
| 6. Slow in and slow out | Closely spaced positions appear slow. Wider spacing appears fast. Use the spacing around each pose to show acceleration or deceleration. A sharp impact may need full speed right up to contact. |
| 7. Arcs | Track a point through space. Gravity and rotating joints often produce curved paths. Check sudden changes in direction against the forces or intent behind them. |
| 8. Secondary action | A supporting action adds meaning to the main one. A glance during a walk can reveal hesitation while the walk stays readable. |
| 9. Timing | The time between events shapes perceived weight, energy and intent. Try the same poses over different durations. |
| 10. Exaggeration | Push the most expressive part of a pose, path or pause until the idea reads at the intended viewing size. |
| 11. Solid drawing | Preserve volume, balance, perspective and weight as forms turn. In 3D, inspect the camera silhouette for awkward overlaps and foreshortening even when the model is accurate. |
| 12. Appeal | Clear shapes, rhythm and distinctive choices give an action character. Decide what quality the movement should convey and simplify competing details. |

## Exercise — a bouncing ball

Use a fixed view and a level floor. Draw the ball in successive frames or key its position in 3D. Begin with a rigid circle or sphere so you can judge the motion before adding deformation.

1. **Place the contacts.** At 24 frames per second, put the ball on the floor at frames 0 and 12. Place the highest point at frame 6. The flight lasts half a second.
2. **Shape the spacing.** Move the ball horizontally at constant speed. For the vertical position, use the heights below. Measure from the floor to the bottom of the ball as a percentage of its maximum clearance.

| Frame | 0 | 2 | 4 | 6 | 8 | 10 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Height | 0% | 56% | 89% | 100% | 89% | 56% | 0% |

3. **Check the arc.** The heights approximate a parabola under constant gravity. Vertical motion slows near the top while horizontal travel continues. At a bounce the vertical velocity reverses abruptly. In a curve editor, split the incoming and outgoing tangents at contact if smoothing makes the ball hover.
4. **Compare timing and spacing.** Double the frame numbers to stretch the same path over a full second. Then restore the original duration and change only the intermediate heights. Which version feels floaty? Which change affected the rhythm of the contacts?
5. **Add elasticity.** Try a brief squash on impact and a stretch along the direction of travel. Keep the bottom touching the floor during compression. Compare the result with the rigid version.

A passive bounce needs no deliberate windup. To suggest that the ball chooses to jump, add a small crouch before takeoff. That single change introduces anticipation and gives the motion intent.

*Further reading — Frank Thomas and Ollie Johnston, The Illusion of Life: Disney Animation (1981).*
