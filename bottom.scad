include <case.scad>

module sensor_holes_horiz(spacing=16, width=0.6, length=4) {
	translate([-spacing, 0, 0])
	for (i = [0:2]) {
		translate([i*spacing, 0, bottom/2])
		cube([width, length, bottom], center=true);
	}
}

module sensor_holes_vert(spacing=10, width=0.6, length=4) {
	translate([0, -spacing, 0])
	for (i = [0:2]) {
		translate([0, i*spacing, bottom/2])
		cube([length, width, bottom], center=true);
	}
}

module bottom_cutouts(h=0.2) {
	length = 18;
	for (i = [0:1])
	mirror([i, 0, 0])
	translate([-inner_x/2+2.8, 0, 0])
	cube([1, length, 2*h], center=true);
}

module bottom() {
	difference() {
		union() {
			difference() {
				translate([-(inner_x+2*wall)/2, -(inner_y+2*wall)/2, 0])
				cube([inner_x+2*wall, inner_y+2*wall, bottom+bottom_height]);

				translate([-inner_x/2, -inner_y/2, bottom])
				cube([inner_x, inner_y, bottom_height]);

				translate([0, 0, bottom])
				bottom_cutouts();
			}
			translate([0, 0, bottom])
			corners(screw_pitch_x, screw_pitch_y, h=sensor_board_clearance);
			translate([0, 0, bottom+bottom_height])
			battery_cutout(h=base_height);
		}
		translate([x_offset, 0, 0])
		union() {
			sensor_holes_horiz();
			//sensor_holes_vert();
		}
		screw_holes(height=bottom+bottom_height, d=2.2);
	}
}

bottom();
