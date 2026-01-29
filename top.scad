include <case.scad>

module top() {
	difference() {
		union() {
			difference() {
				translate([-(inner_x+2*wall)/2, -(inner_y+2*wall)/2, 0])
				cube([inner_x+2*wall, inner_y+2*wall, base_height+top_height]);

				translate([-inner_x/2, -inner_y/2, 0])
				cube([inner_x, inner_y, base_height+top_height]);

				battery_cutout(h=base_height, clearance=0.1);
			}
			corners(screw_pitch_x, screw_pitch_y, h=base_height);
		}
		screw_holes(height=base_height, d=thread_drill(2), head_height=0);
	}
}

top();
