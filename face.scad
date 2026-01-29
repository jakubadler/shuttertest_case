include <case.scad>

module button_cutout(h, d=5, wall=0.4, thickness=0.6, overhang=0.4) {
	pad_width = d/2;
	pad_length = d;
	difference() {
		union() {
			cylinder(h=h, d=d+2*wall);

			translate([-(pad_width+2*wall)/2, 0, 0])
			cube([pad_width+2*wall, pad_length, h]);
		}
		cylinder(h=h, d=d);

		translate([-pad_width/2, 0, h-thickness])
		cube([pad_width, pad_length, thickness]);
	}
	cylinder(h=overhang, d=d);
}

module face(h=2.5) {
	difference() {
		union() {
			translate([-(inner_x+2*wall)/2, -(inner_y+2*wall)/2, 0])
			cube([inner_x+2*wall, inner_y+2*wall, h]);

			for (i = [-1, 1])
			for (j = [-1, 1])
			translate([i*44/2, j*25/2, -(top_height-pcb_thickness)])
			cylinder(h=top_height-pcb_thickness, d=5);

			clearance = 0.1;
			translate([0, 0, -1/2])
			difference() {
				cube([inner_x-clearance, inner_y-clearance, 1], center=true);
				cube([inner_x-2, inner_y-2, 1], center=true);
			}

		}

		// Display cutout
		display_x = 28;
		display_y = 17;
		translate([0, 2, 0]) {
			translate([0, 0, h/2])
			cube([display_x, display_y, h], center=true);
			hull() {
				for (i = [-1, 1])
				for (j = [-1, 1])
				translate([i*display_x/2, j*display_y/2, 0.5])
				cylinder(h=2, d1=0, d2=4);
			}
		}

		translate([52/2-4, -33/2+12, 0])
		//rotate([0, 0, 180])
		button_cutout(h);

		// LED hole
		translate([52/2-5.8, 33/2-14, 0])
		cylinder(h=h, d=1.75);

		translate([0, 0, h])
		mirror([0, 0, 1])
		screw_holes(height=h+top_height-pcb_thickness, d=2.2, head_height=2);
	}
}

face();
