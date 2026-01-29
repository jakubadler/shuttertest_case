pcb_x = 52;
pcb_y = 33;
clearance = 0.1;
inner_x = pcb_x+2*clearance;
inner_y = pcb_y+2*clearance;
screw_pitch_x = 44;
screw_pitch_y = 25;
wall = 1.5;
bottom = 1.8;
x_offset = 25 - inner_x/2;
base_height = 6.5;
top_height = 6;
sensor_board_clearance = 1.25;
pcb_thickness = 1.25;
bottom_height = sensor_board_clearance + pcb_thickness;

function thread_drill(d) = 0.85*d;

module screw_holes(height, d, x=44, y=25, head_d=3.8, head_height=1.3) {
	translate([-x/2, -y/2, 0])
	for (i = [0:1])
	for (j = [0:1])
	translate([i*x, j*y])
	union() {
		cylinder(height, d=d);
		cylinder(head_height, d=head_d);
		//translate([0, 0, head_height])
		//cylinder(0.3*head_height, d1=head_d, d2=d);
	}
}

module corners(pitch_x, pitch_y, h=1.25, d=4) {
	// TODO: Round corner.
	w=6.5;
	for (i = [0:1])
	mirror([i, 0, 0])
	for (j = [0:1])
	mirror([0, j, 0])
	union() {
		translate([-inner_x/2, -inner_y/2, 0])
		cube([w, w, h-0.2], center=false);
		translate([-pitch_x/2, -pitch_y/2, 0])
		cylinder(h, d=d);
	}
}

module battery_cutout(w=22, h=5, clearance=0) {
	width=w+2*clearance;
	height=h+clearance;
	x_offset=-5.572;
	translate([x_offset-width/2, inner_y/2, 0])
	cube([width, wall, height]);
}
