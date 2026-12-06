//
// Parametric Test Tube Propagation Rack
// =====================================
//
// A wall-mounted plant propagation rack: a tapered slab with blind
// sockets that swallow the bottom of each test tube, hung on a printed
// 45 degree french cleat. The cleat takes wood screws, drywall anchors
// or adhesive mounting strips; the rack itself just lifts off.
//
// The sockets are blind on purpose. Nothing relies on the tube having a
// rolled lip, so flat-cut and beveled tubes work the same. The glass
// holds the water; the socket only has to hold the glass.
//
// Side view, wall on the left, rack hung on the cleat:
//
//    wall
//    |  +--+                    <- hook material above the pocket
//    |  |##|\                   <- 45 deg mating faces. The cleat apex
//    |  |##| \    _______          is at the FRONT, so the rack's
//    |  |##|  \  |       |         weight pulls it inward.
//    |  |##|   \ | socket |
//    |  |##|    \|       |
//    |  +--+     \_______/
//    |    |                  \
//    |    | ====              \  <- reveal grooves
//    |    | ====               \
//    |    +---------------------+
//
// The cleat sits HIGH on purpose. Full tubes put the centre of gravity
// well above and well in front of the slab, and a hook down near the
// bottom lets all of that lean out at the top: the joint's fit
// clearance becomes a few millimetres of visible tilt by the time you
// get to the tube rims. Hooked near the top, the same moment presses
// the bottom of the slab into the wall instead. The cost is depth --
// the pocket now sits behind the sockets rather than below them, so the
// slab is cleat_thickness fatter. Set cleat_from_top past the socket
// floors and it drops back to the shallow-slab arrangement.
//
// The pocket is also narrower than the slab, so the back face at each
// end still bears on the wall and the rack hangs plumb.
//
// Render one part at a time with `part` below. Everything is in mm.
//

/* [Part Selection] */

// Which part to render.
//   both      - slab and cleat arranged for a single plate
//   rack      - just the slab
//   cleat     - just the wall strip, laid flat for printing
//   assembled - preview of the two mated, with ghost tubes
part = "both"; // [both, rack, cleat, assembled]

/* [Test Tubes] */

// Outer diameter of the test tube. 25 is the usual propagation size;
// lab tubes run anywhere from 12 to 30.
tube_od = 25;

// Overall tube length. Only affects the assembled preview and how much
// tube stands proud of the slab.
tube_length = 150;

// Diametral clearance added to tube_od for the socket bore. 0.6 is a
// close but easy fit on a well-tuned printer.
tube_clearance = 0.6;

// How deep the tube sits into the slab, measured from the top face to
// the deepest point of the socket. Deeper is more stable and hides
// more of the water line.
socket_depth = 45;

// Socket floor shape. "round" matches a round-bottomed tube so it
// seats fully; "flat" suits flat-bottomed tubes and vials.
socket_bottom = "round"; // [round, flat]

// Chamfer around the socket mouth. Hides the bore-to-glass gap and
// keeps the top edge from chipping.
socket_chamfer = 1.2;

/* [Layout] */

// How many tubes.
tube_count = 5;

// Arrangement. "row" is a single line. "stagger" is two offset rows:
// denser along the wall, but the slab gets deeper.
layout = "row"; // [row, stagger]

// Centre-to-centre spacing along the rack.
tube_pitch = 40;

// Centre-to-centre depth between the two rows. Only used when
// layout = "stagger".
row_pitch = 32;

// Material left beyond the end sockets, measured at the deepest point
// of the sockets, where the taper has already pulled the ends in.
end_margin = 10;

// Material between the front sockets and the front face, measured at
// the deepest point of the sockets.
front_wall = 4;

// Material between the back sockets and whatever is behind them: the
// wall face when the cleat pocket is below the sockets, the pocket
// itself when the cleat is mounted high.
back_wall = 4;

/* [Slab] */

// Material under the deepest point of the sockets.
socket_floor = 3;

// Solid band below the sockets. Visual mass, and where the reveal
// grooves live.
plinth_height = 32;

// Degrees the front face and the ends lean in going down. 0 is a plain
// slab; 5 to 8 gives the tapered mid-century look.
body_taper = 5;

// Plan-view corner radius at the top face.
corner_radius = 6;

// Chamfer on the top face edge.
top_chamfer = 2;

// Chamfer on the bottom face edge. Also hides first-layer squish.
bottom_chamfer = 1;

/* [Reveal Grooves] */

// Cut shadow lines around the front and the ends. Pure decoration, and
// the detail that makes this read mid-century rather than utilitarian.
reveal_groove = true;

// How many parallel grooves.
reveal_groove_count = 3;

// Height of the lowest groove above the bottom face.
reveal_groove_z = 8;

// Centre-to-centre spacing between grooves.
reveal_groove_pitch = 6;

// Height of each groove.
reveal_groove_height = 2.5;

// How far each groove cuts into the surface.
reveal_groove_depth = 1.5;

// Ramp the top face of each groove at 45 degrees. The slab prints
// sockets-up, so a square-cut groove leaves its top face cantilevered
// reveal_groove_depth straight out into air -- fine at 1mm, droopy by
// 3mm, and supports in a 2mm decorative slot are worse than the droop.
// The ramp removes the overhang entirely at any depth. Set false for a
// square channel if you are printing shallow and slow.
reveal_groove_ramp = true;

/* [Sight Window] */

// Cut a window through the front wall into the sockets, so you can see
// the glass, the water line and the roots. Independent of the reveal
// grooves, which stay decorative down in the plinth.
sight_window = true;

// "slit" cuts one narrow window per socket: a sight glass per tube, and
// the only unsupported span is sight_window_width at the top of each
// slit. "band" cuts a single slot straight across, breaching every
// bore -- a stronger line, but the front wall above it is then carried
// only by the webs between sockets, so each of those spans becomes a
// bore-width bridge.
sight_window_mode = "slit"; // [slit, band]

// Height of the window's bottom edge above the slab's bottom face. The
// water and root zone runs from the socket floors up, so sitting this
// just above them is usually what you want.
sight_window_z = 42;

// Height of the window.
sight_window_height = 24;

// Width of each slit. Ignored in "band" mode, which derives its width
// from the socket layout.
sight_window_width = 8;

// Corner radius of the opening. Rounded corners read as deliberate and
// print better than sharp ones.
sight_window_radius = 2;

/* [French Cleat] */

// Thickness of the wall cleat. This is also how deep the rack's back
// pocket is, and with a high cleat the pocket sits behind the sockets,
// so every millimetre here is a millimetre of slab depth.
cleat_thickness = 8;

// Height of the wall cleat. Keep it tall enough for whatever adhesive
// strips or anchors you plan to use.
cleat_height = 28;

// Distance from the slab's top face down to the highest point of the
// cleat pocket. Small values hang the rack from near its top, which is
// what you want. Larger than socket_depth + socket_floor drops the
// pocket below the sockets and the slab gets shallower.
cleat_from_top = 10;

// Bevel angle from horizontal. 45 is standard; shallower prints more
// easily, steeper resists lift-off harder.
cleat_angle = 45;

// How much narrower than the slab the cleat is, per side. The leftover
// back face at each end is what keeps the rack plumb. Treated as a cap,
// not an absolute -- see cleat_width below.
cleat_width_margin = 20;

// Clearance in front of the cleat inside the pocket.
cleat_fit_clearance = 0.6;

// Vertical clearance above the cleat bevel. The rack simply seats this
// much lower.
cleat_slope_clearance = 0.4;

// Screw holes through the cleat. -1 picks a count from the cleat's
// width; 0 is adhesive strips only.
cleat_screw_count = -1; // [-1:8]

// Screw shank clearance hole diameter. #8 wood screw ~4.5, M4 ~4.3.
cleat_screw_dia = 4.5;

// Counterbore diameter for the screw head.
cleat_counterbore_dia = 9;

// Counterbore depth. Must be shallower than cleat_thickness and deep
// enough to bury the head below the front face.
cleat_counterbore_depth = 3.5;

/* [Hidden] */

// Cutter overshoot, to avoid coincident faces.
epsilon = 0.05;

// Render quality. Higher is smoother and slower.
$fn = 96;

//
// --- Derived: heights and the taper ---
//

bore          = tube_od + tube_clearance;
body_height   = plinth_height + socket_floor + socket_depth;
socket_deep_z = plinth_height + socket_floor;

// The taper is applied between the two chamfers, as an inset of the
// front face and both ends. The back face stays flat and vertical at
// y = 0 at every height, so it can bear on the wall.
taper_span = body_height - top_chamfer - bottom_chamfer;
bot_inset  = taper_span * tan(body_taper);

function profile_inset(z) =
    bot_inset * (1 - (min(max(z, bottom_chamfer), body_height - top_chamfer)
                      - bottom_chamfer) / taper_span);

// Because the faces lean in going down, the thinnest wall around a
// socket is at its deepest point, not at its mouth. front_wall and
// end_margin are honoured there, which makes the slab this much fatter
// at the top.
taper_margin = profile_inset(socket_deep_z);

//
// --- Derived: cleat pocket placement ---
//

pocket_depth = cleat_thickness + cleat_fit_clearance;

// Highest point of the pocket. The pocket runs from here down through
// the bottom face, so the rack drops straight onto the cleat.
pocket_top_z = body_height - cleat_from_top;

// Whether the pocket reaches up into the socket zone. If it does, the
// sockets have to move forward to clear it; if not, they only need
// back_wall to the wall face. The 2mm slack keeps a near-miss from
// leaving a paper-thin web above the pocket.
pocket_behind_sockets = pocket_top_z > socket_deep_z - 2;

socket_y_back = pocket_behind_sockets ? pocket_depth + back_wall : back_wall;

// Where the cleat's own apex ends up once the rack has settled onto it.
cleat_seat_z = pocket_top_z - cleat_slope_clearance
               - cleat_fit_clearance * tan(cleat_angle);

//
// --- Derived: socket layout and slab footprint ---
//

// Socket positions, raw: first tube centre at x = 0, back row as far
// back as it can go, front row offset half a pitch when staggered.
function row_split() =
    layout == "stagger"
        ? [ceil(tube_count / 2), tube_count - ceil(tube_count / 2)]
        : [tube_count, 0];

function tube_raw() =
    let (s = row_split(), nb = s[0], nf = s[1],
         y_back  = socket_y_back + bore / 2,
         y_front = socket_y_back + bore / 2 + row_pitch)
    concat(
        [for (i = [0 : nb - 1]) [i * tube_pitch, y_back]],
        nf > 0
            ? [for (i = [0 : nf - 1]) [i * tube_pitch + tube_pitch / 2, y_front]]
            : []
    );

function raw_x_span() = max([for (p = tube_raw()) p[0]]);

// Socket positions, centred on the origin in X.
function tube_pos() = [for (p = tube_raw()) [p[0] - raw_x_span() / 2, p[1]]];

// Y of the frontmost row of bores. A window cut from the front face
// reaches this row and no further, so on a staggered rack the back row
// stays hidden.
function front_row_y() = max([for (p = tube_raw()) p[1]]);

body_width = raw_x_span() + bore + 2 * (end_margin + taper_margin);
// Only pay for the second row's depth if something actually lands in
// it. "stagger" with a single tube is still one row.
body_depth = socket_y_back + bore + front_wall + taper_margin
             + (row_split()[1] > 0 ? row_pitch : 0);

//
// --- Derived: cleat ---
//

// Slab width down at the bottom face, after the taper and the chamfer
// have eaten into it. The cleat pocket has to fit inside this, not
// inside the wider top.
bottom_width = body_width - 2 * (bot_inset + bottom_chamfer);

// As wide as cleat_width_margin allows, but never less than half the
// slab and never wider than the tapered bottom can hold. A fixed margin
// is fine on a five-tube rack and nonsense on a one-tube rack, so it is
// a cap rather than the whole rule.
cleat_width = min(bottom_width - 4,
                  max(body_width * 0.5,
                      body_width - 2 * cleat_width_margin));

cleat_drop = cleat_thickness * tan(cleat_angle);

// One screw per 100mm of cleat, at least one. A single-tube rack does
// not need two.
screw_count = cleat_screw_count < 0
    ? max(1, ceil(cleat_width / 100))
    : cleat_screw_count;

//
// --- Derived: how deep the reveal grooves can go ---
//

// Lowest groove is the worst case: the taper has pulled the faces
// furthest in there, so there is least material between the surface and
// whatever sits behind it.
groove_z_lo   = reveal_groove_z;
groove_z_hi   = reveal_groove_z
                + (reveal_groove_count - 1) * reveal_groove_pitch
                + reveal_groove_height;
groove_inset  = profile_inset(groove_z_lo);

// Grooves below the socket floors only have to stay clear of the cleat
// pocket. Grooves that reach the socket zone have to clear the sockets
// too, which is much tighter.
groove_in_sockets = groove_z_hi > socket_deep_z;

groove_front_room = min(
    body_depth - groove_inset - pocket_depth,
    groove_in_sockets ? front_wall : 999999);

// The ends are usually the binding constraint, because the cleat pocket
// runs out to cleat_width and the taper pulls the end faces inward.
groove_end_room = min(
    body_width / 2 - groove_inset - cleat_width / 2,
    groove_in_sockets ? end_margin : 999999);

// Keep 2mm of material behind the deepest point of any groove.
groove_max_depth = min(groove_front_room, groove_end_room) - 2;

// Width of the band-mode window: the socket group plus 3mm each side.
band_width = raw_x_span() + bore + 6;

//
// --- Sanity checks ---
//

assert(tube_count >= 1, "tube_count must be at least 1");
assert(socket_depth < tube_length,
       "socket_depth must be less than tube_length");
assert(socket_bottom == "flat" || socket_depth > bore / 2 + 1,
       "a round socket floor needs socket_depth greater than the tube radius");
assert(back_wall >= 2, "back_wall under 2mm is not a wall");
assert(tube_pitch >= bore + 3,
       "tube_pitch leaves less than 3mm of wall between sockets");
assert(layout != "stagger"
       || sqrt(pow(tube_pitch / 2, 2) + pow(row_pitch, 2)) >= bore + 3,
       "staggered sockets are closer than 3mm; raise row_pitch or tube_pitch");
assert(cleat_from_top >= 6,
       "cleat_from_top leaves too little material above the pocket to hook on");
assert(cleat_drop < cleat_height,
       "cleat_angle and cleat_thickness make the bevel taller than the cleat");
assert(cleat_height <= cleat_seat_z,
       "the cleat hangs below the slab; lower cleat_height or cleat_from_top");
assert(cleat_counterbore_depth < cleat_thickness - 1,
       "cleat_counterbore_depth leaves under 1mm of material behind the screw head");
assert(cleat_width >= 20,
       "the slab is too narrow to hang on anything; widen it or lower body_taper");
assert(screw_count == 0
       || cleat_width / screw_count >= cleat_counterbore_dia + 2,
       "cleat_screw_count puts the counterbores into each other; use fewer screws");
assert(body_depth - bot_inset - pocket_depth >= 3,
       "the slab is too shallow for the cleat pocket; reduce cleat_thickness or body_taper, or raise front_wall");
assert(bottom_width > 2 * corner_radius,
       "body_taper and corner_radius consume the whole width at the bottom");
assert(!reveal_groove || reveal_groove_count >= 1,
       "reveal_groove_count must be at least 1; set reveal_groove false instead");
assert(!reveal_groove || reveal_groove_pitch >= reveal_groove_height + 1,
       "reveal_groove_pitch leaves under 1mm of rib between grooves");
assert(!reveal_groove || reveal_groove_z >= bottom_chamfer,
       "the lowest reveal groove runs into the bottom chamfer");
assert(!reveal_groove
       || reveal_groove_z + (reveal_groove_count - 1) * reveal_groove_pitch
          + reveal_groove_height <= body_height - top_chamfer,
       "the reveal grooves run past the top chamfer; drop the count, pitch or start height");
assert(!sight_window || sight_window_z >= socket_deep_z + 2,
       "sight_window_z cuts into the socket floors; raise it");
assert(!sight_window
       || sight_window_z + sight_window_height
          <= body_height - top_chamfer - 2,
       "the sight window runs into the top chamfer; lower sight_window_z or sight_window_height");
assert(!sight_window || sight_window_mode == "band"
       || sight_window_width <= bore - 4,
       "sight_window_width is wider than the bore it looks into");
assert(!sight_window || sight_window_mode != "band"
       || band_width / 2
          <= body_width / 2 - profile_inset(sight_window_z) - 3,
       "the band window would break out of the ends; lower body_taper or widen end_margin");
assert(!sight_window || sight_window_mode != "slit" || layout != "stagger"
       || tube_pitch - bore - sight_window_width >= 4,
       "a back-row slit leaves under 2mm of web between the front sockets; narrow sight_window_width or raise tube_pitch");
assert(!reveal_groove || reveal_groove_depth <= groove_max_depth,
       str("reveal_groove_depth of ", reveal_groove_depth,
           " leaves under 2mm behind the groove; max here is ",
           groove_max_depth,
           ". The ends are usually what binds: widen the slab, raise ",
           "cleat_width_margin, or lower body_taper."));

//
// --- Primitives ---
//

// Plan-view outline of the slab, shrunk by `inset` on the front face
// and both ends. The back edge stays on y = 0 at every inset, which is
// what keeps the wall face flat all the way down the taper. A negative
// inset grows the outline; the reveal grooves use that to guarantee
// their cut breaks the surface.
module body_profile(inset) {
    w = body_width - 2 * inset;
    d = body_depth - inset;
    r = max(0.01, min(corner_radius - inset, w / 2 - 0.01, d / 2 - 0.01));

    hull()
        for (x = [-w / 2 + r, w / 2 - r], y = [r, d - r])
            translate([x, y]) circle(r = r);
}

// A paper-thin slice of the slab outline at height z, for hulling.
module profile_slice(inset, z) {
    translate([0, 0, z])
        linear_extrude(height = 0.01)
            body_profile(inset);
}

// Extrude a cross-section drawn in (y, z) along the X axis, centred on
// the origin. `pts` are [y, z] pairs.
module yz_prism(pts, length) {
    translate([-length / 2, 0, 0])
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                linear_extrude(height = length)
                    polygon(points = pts);
}

//
// --- Rack ---
//

// Tapered slab, chamfered top and bottom.
module rack_body() {
    z_bot = bottom_chamfer;
    z_top = body_height - top_chamfer;

    union() {
        hull() {
            profile_slice(bot_inset + bottom_chamfer, 0);
            profile_slice(bot_inset, z_bot);
        }
        hull() {
            profile_slice(bot_inset, z_bot);
            profile_slice(0, z_top);
        }
        hull() {
            profile_slice(0, z_top);
            profile_slice(top_chamfer, body_height - 0.01);
        }
    }
}

// One blind tube socket, open at the top face.
module socket(p) {
    translate([p[0], p[1], 0]) {
        if (socket_bottom == "round") {
            translate([0, 0, socket_deep_z + bore / 2]) {
                sphere(d = bore);
                cylinder(h = socket_depth - bore / 2 + epsilon, d = bore);
            }
        } else {
            translate([0, 0, socket_deep_z])
                cylinder(h = socket_depth + epsilon, d = bore);
        }

        translate([0, 0, body_height - socket_chamfer])
            cylinder(h = socket_chamfer + epsilon,
                     d1 = bore, d2 = bore + 2 * socket_chamfer);
    }
}

// Channel in the back of the slab that drops over the wall cleat. Open
// at the bottom face, closed above by the mating plane. That plane is
// the only overhang in the part, and at 45 degrees it is
// self-supporting.
module cleat_pocket() {
    y0 = -epsilon;
    y1 = pocket_depth;
    z0 = pocket_top_z - (y1 - y0) * tan(cleat_angle);

    yz_prism([[y0, -epsilon], [y1, -epsilon], [y1, pocket_top_z], [y0, z0]],
             cleat_width);
}

// One contour-following shadow line: a square channel with an optional
// 45 degree ramp on its top face. Clipped off the back 2mm so the wall
// face stays unbroken.
//
// The cutter is an oversized block minus a core. The core sits
// reveal_groove_depth inside the slab surface up to z_sq, then ramps
// back out to flush at the top of the groove -- so the groove floor is
// a crisp step and its ceiling is either square or self-supporting.
module reveal_cut(i) {
    z0   = reveal_groove_z + i * reveal_groove_pitch;
    z1   = z0 + reveal_groove_height;
    rise = reveal_groove_ramp
        ? min(reveal_groove_depth, reveal_groove_height)
        : 0;
    z_sq = z1 - rise;

    intersection() {
        difference() {
            translate([0, 0, z0])
                linear_extrude(height = reveal_groove_height)
                    body_profile(profile_inset(z1) - 2);

            union() {
                hull() {
                    profile_slice(profile_inset(z0) + reveal_groove_depth,
                                  z0 - 0.5);
                    profile_slice(profile_inset(z_sq) + reveal_groove_depth,
                                  z_sq);
                }
                if (rise > 0)
                    hull() {
                        profile_slice(profile_inset(z_sq) + reveal_groove_depth,
                                      z_sq);
                        profile_slice(profile_inset(z1), z1);
                    }
            }
        }

        translate([-body_width, 2, z0 - 1])
            cube([body_width * 2, body_depth + 10,
                  reveal_groove_height + 2]);
    }
}

// One rounded-rectangle window, cut from outside the front face inward
// to y_inner. Set y_inner 1mm past the front edge of the bore and the
// cut breaks through across the whole opening width rather than leaving
// a crescent of wall at the edges.
module sight_cutter(x_center, w, y_inner) {
    h = sight_window_height;
    r = max(0.01, min(sight_window_radius, w / 2 - 0.01, h / 2 - 0.01));

    translate([x_center, y_inner, sight_window_z + h / 2])
        rotate([-90, 0, 0])
            linear_extrude(height = body_depth + 8 - y_inner)
                offset(r = r)
                    offset(r = -r)
                        square([w, h], center = true);
}

module sight_windows() {
    if (sight_window_mode == "band") {
        sight_cutter(0, band_width, front_row_y() + bore / 2 - 1);
    } else {
        for (p = tube_pos())
            sight_cutter(p[0], sight_window_width, p[1] + bore / 2 - 1);
    }
}

module rack_part() {
    difference() {
        rack_body();
        for (p = tube_pos()) socket(p);
        cleat_pocket();
        if (reveal_groove)
            for (i = [0 : reveal_groove_count - 1]) reveal_cut(i);
        if (sight_window) sight_windows();
    }
}

//
// --- Cleat ---
//

// Right trapezoid in cross-section: full thickness at the front, bevel
// cut away at the back top. The apex therefore sits at the front, which
// is the orientation that pulls the hung part toward the wall.
module cleat_solid() {
    yz_prism([[0, 0],
              [cleat_thickness, 0],
              [cleat_thickness, cleat_height],
              [0, cleat_height - cleat_drop]],
             cleat_width);
}

// Counterbored screw holes, bored front to back below the bevel.
module cleat_screws() {
    step = cleat_width / screw_count;
    z    = (cleat_height - cleat_drop) / 2;

    for (i = [0 : screw_count - 1]) {
        translate([-cleat_width / 2 + step / 2 + i * step, 0, z])
            rotate([-90, 0, 0]) {
                translate([0, 0, -epsilon])
                    cylinder(h = cleat_thickness + 2 * epsilon,
                             d = cleat_screw_dia);
                translate([0, 0, cleat_thickness - cleat_counterbore_depth])
                    cylinder(h = cleat_counterbore_depth + epsilon,
                             d = cleat_counterbore_dia);
            }
    }
}

// Wall orientation: back face on y = 0, bevel at the top.
module cleat_part() {
    difference() {
        cleat_solid();
        if (screw_count > 0) cleat_screws();
    }
}

// Print orientation: back face on the bed, bevel self-supporting.
module cleat_flat() {
    rotate([90, 0, 0]) cleat_part();
}

//
// --- Preview helpers ---
//

module ghost_tubes() {
    lift = (socket_bottom == "round") ? tube_od / 2 : 0;

    for (p = tube_pos())
        translate([p[0], p[1], socket_deep_z + lift])
            %union() {
                cylinder(h = tube_length - lift, d = tube_od);
                if (lift > 0) sphere(d = tube_od);
            }
}

//
// --- Assemble the final model ---
//

if (part == "rack") {
    rack_part();
} else if (part == "cleat") {
    cleat_flat();
} else if (part == "both") {
    rack_part();
    translate([0, -12, 0]) cleat_flat();
} else if (part == "assembled") {
    rack_part();
    translate([0, 0, cleat_seat_z - cleat_height]) cleat_part();
    ghost_tubes();
} else {
    assert(false, "part must be both, rack, cleat or assembled");
}

echo(str("slab ", body_width, " x ", body_depth, " x ", body_height, " mm"));
echo(str("tube standing proud of the slab: ", tube_length - socket_depth, " mm"));
echo(str("cleat ", cleat_width, " x ", cleat_thickness, " x ", cleat_height,
         " mm, ", screw_count, " screw(s)"));
echo(str("slab top face sits ", body_height - cleat_seat_z,
         " mm above the top edge of the mounted cleat"));
echo(str("cleat pocket ", pocket_behind_sockets ? "behind" : "below",
         " the sockets"));
if (reveal_groove)
    echo(str("reveal groove depth ", reveal_groove_depth,
             " of a possible ", groove_max_depth));
if (sight_window)
    echo(str("sight window: ", sight_window_mode, ", z ", sight_window_z,
             " to ", sight_window_z + sight_window_height,
             ", unsupported span ",
             sight_window_mode == "band" ? bore : sight_window_width,
             " mm"));

//
// --- PRINT NOTES ---
//
// RACK: bottom face on the bed, sockets pointing up. No supports. The
// 45 degree cleat mating plane is exactly at the self-supporting limit;
// the tapered faces lean outward going up, which is free, and
// reveal_groove_ramp keeps the grooves clean.
//
// The sight window is the one place that needs real bridging, because
// the front wall above it resumes over open air. In "slit" mode that
// span is sight_window_width, anchored in the wall either side of each
// slit -- 8mm, nothing. In "band" mode the wall above is carried only
// by the webs between sockets, so each span is a full bore width:
// ~26mm at the default tube, which any reasonably tuned printer
// bridges, but slow the first layer over it if the underside matters.
//
// CLEAT: back face on the bed. part = "cleat" already orients it.
// No supports.
//
// MATERIAL: PETG or ASA. This sits in daylight with water in it, and
// PLA creeps under sustained load and goes brittle in UV. 3 or 4
// perimeters, 15-20% gyroid. The plinth is mostly dead volume.
//
// FIT TUNING: if the tubes are tight, raise tube_clearance by 0.2 and
// reprint; if they rattle, drop it to 0.4. The cleat pair is forgiving
// and wants to be loose rather than snug.
//
// NOT WATERTIGHT, and it does not need to be: the glass holds the
// water. There is no drain hole on purpose, because a drain on a wall
// piece drips down the wall.
//
