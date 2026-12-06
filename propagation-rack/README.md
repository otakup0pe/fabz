# Test Tube Propagation Rack

Vaugely mid century modern wall-mounted plant propagation rack. A
tapered slab with blind sockets that swallow the bottom of each test
tube, hung on a printed 45 degree french cleat. Parametric OpenSCAD
design.

A sight window (optionally) cuts through the front wall into the
sockets so you can see the water line and the roots without tubes out.
Two modes: `slit` puts a narrow window in front of each tube, `band`
runs one slot straight across and breaches every socket.

Two printed parts:

- **rack** -- the slab, with a recessed pocket in its back
- **cleat** -- the strip that goes on the wall

The pocket is narrower than the slab, so the back face at each end still
bears on the wall. The rack hangs flush and plumb, and it lifts straight
off for cleaning or refilling.

The pocket reaches up to near the slab's top face, which is where you
want to hang something whose centre of gravity is a long way above and
in front of it. Hook a rack like this near the bottom and the joint's
fit clearance turns into millimetres of visible lean by the time you
reach the tube rims; hook it near the top and the same moment presses
the bottom of the slab into the wall. The cost is depth -- the pocket
sits behind the sockets rather than below them, so the slab is
`cleat_thickness` fatter. Push `cleat_from_top` past the socket floors
and it reverts to a shallower slab with a low hook.

## Parameters

All dimensions are parametric via the OpenSCAD Customizer. Defaults are
for a 25 x 150 mm propagation tube, five across.

| Parameter | Default | Notes |
| --- | --- | --- |
| `part` | `both` | `both`, `rack`, `cleat`, or `assembled` for a preview |
| `tube_od` | 25 | Tube outer diameter |
| `tube_length` | 150 | Only affects the preview and the standing-proud echo |
| `tube_clearance` | 0.6 | Diametral fit clearance; tune for your printer |
| `socket_depth` | 45 | Deeper is more stable and hides more of the water line |
| `socket_bottom` | `round` | `round` for round-bottomed tubes, `flat` for vials |
| `tube_count` | 5 | Any count |
| `layout` | `row` | `row` for a single line, `stagger` for two offset rows |
| `tube_pitch` | 40 | Centre to centre along the rack |
| `body_taper` | 5 | Degrees the front and ends lean in going down; 0 for a plain slab |
| `plinth_height` | 32 | Solid band below the sockets; visual mass, and where the grooves live |
| `reveal_groove` | true | Shadow lines around the front and the ends |
| `reveal_groove_count` | 3 | How many parallel grooves |
| `reveal_groove_pitch` | 6 | Centre to centre between grooves |
| `reveal_groove_depth` | 1.5 | How far each groove cuts in |
| `reveal_groove_ramp` | true | 45° ramp on each groove's top face, so it prints support-free |
| `sight_window` | true | Window through the front wall into the sockets |
| `sight_window_mode` | `slit` | `slit` for one per tube, `band` for a single slot across |
| `sight_window_z` | 42 | Bottom edge above the slab's bottom face; socket floors are at 35 |
| `sight_window_height` | 24 | Height of the opening |
| `sight_window_width` | 8 | Slit width; derived in `band` mode |
| `cleat_thickness` | 8 | Also the pocket depth, and therefore slab depth |
| `cleat_height` | 28 | Must fit between the pocket top and the slab bottom |
| `cleat_from_top` | 10 | Slab top face down to the top of the pocket |
| `cleat_screw_count` | -1 | -1 derives a count from cleat width; 0 for adhesive strips only |

The slab footprint is derived, not set: it grows from the socket
layout, the wall thicknesses, and the taper. A run of asserts catches
the combinations that would break the geometry (grooves running past
the chamfers, sockets closer than 3 mm, a cleat that would hang below
the slab, counterbores running into each other) rather than silently
producing a bad part.

## Print

- Material: PETG or ASA. If using PLA make sure it is not overly
  exposed to UV.
- Rack orientation: bottom face on the bed, sockets up. No supports. The
  only overhang is the 45 degree cleat mating plane.
- Cleat orientation: back face on the bed. `part = "cleat"` already
  orients it this way. No supports.
- Settings: 3-4 perimeters, 15-20% gyroid. The plinth is mostly dead
  volume.

Printing sockets-up means a square-cut reveal groove leaves its top face
cantilevered `reveal_groove_depth` out into air -- fine at 1 mm, droopy
by 3 mm, and supports inside a 2 mm decorative slot cause more damage
than the droop. `reveal_groove_ramp` puts a 45 degree ramp on that face
instead, which removes the overhang at any depth. Turn it off for a
square channel if you are printing shallow grooves slowly.

The sight window is the one feature that needs real bridging, because
the front wall resumes above it over open air. In `slit` mode the span
is `sight_window_width`, anchored in the wall either side of each slit,
so 8 mm and nothing to think about. In `band` mode the wall above is
carried only by the webs between sockets, making each span a full bore
width -- around 26 mm at the default tube. Any tuned printer bridges
that, but slow the layer over it if you care about the underside.

## Mounting

Screws, anchors, or adhesive strips -- the cleat's back face is flat and
full size for exactly that reason.

### Load

Weigh it before you trust a strip. Five filled 25 x 150 mm tubes run
around 400 g (roughly 40 g of glass and 40 ml of water each), and the
printed rack is another 200 g or so in PETG, so the default build is
about 600 g / 1.3 lb.

3M rates [Command Large Picture Hanging
Strips](https://www.command.com/3M/en_US/command/how-to-use/product-weight-limits/)
at 4 lb per set, so two sets carry the default rack with margin. Scale
up the tube count and that margin disappears fast -- water is heavy, and
an adhesive strip failing over a wall full of cuttings is a bad
afternoon. For anything bigger, use the screw holes.
