cable_r = 0.8;  // 導線の半径[mm]
length = 5;  // 部品の長さ[mm]
n = 5;  // 線の本数
hole_dupe_percent = 5;  // 導線の半径に対して何%潰すか
slit_in_nallow_percent = 40;  // スリット内側部分を何%縮小するか
slit_out_nallow_percent = 20;  // スリット外側部分を何%縮小するか
slit_dupe_percent = 25;  // 導線が入る穴に何%重ねるか
cable_tie_dupe_percent = 45;  // 隣の線とどれくらい近づけるか

RESOLUTION = 100;  // 分割数

module hole() {
    difference() {
        cylinder(h = length, r = cable_r, center = true, $fn = RESOLUTION);
        translate([(cable_r + cable_r / 2) - (cable_r * hole_dupe_percent / 100), 0, 0]) {
            cube([cable_r, cable_r * 2, length], center = true);
        }
        translate([-(cable_r + cable_r / 2) + (cable_r * hole_dupe_percent / 100), 0, 0]) {
            cube([cable_r, cable_r * 2, length], center = true);
        }
    }
}

module slit() {
    linear_extrude(height = length, center = true)
        polygon(
            points = [
                [cable_r - (cable_r * slit_out_nallow_percent / 100), cable_r * 2],
                [-cable_r + (cable_r * slit_out_nallow_percent / 100), cable_r * 2],
                [-cable_r + (cable_r * slit_in_nallow_percent / 100), cable_r - (cable_r * slit_dupe_percent / 100)],
                [cable_r - (cable_r * slit_in_nallow_percent / 100), cable_r - (cable_r * slit_dupe_percent / 100)]
            ]
        );
}

module cable_tie() {
    step = cable_r * 4 - (cable_r * 4 * cable_tie_dupe_percent / 100);
    width = (n - 1) * step;
    difference() {
        translate([0, 0, 0]) {
            cube([width + cable_r * 3, cable_r * 3, length], center = true);
        }
        translate([-width / 2, 0, 0]) {
            for (i = [0 : n - 1]) {
                translate([step * i, 0, 0]) {
                    hole();
                    slit();
                }
            }
        }
        translate([width / 2 + cable_r * 1.5, -cable_r * 1.5, 0]) rotate([0, 0, 45]) {
            cube([cable_r, cable_r, length], center = true);
        };
        translate([-width / 2 - cable_r * 1.5, -cable_r * 1.5, 0]) rotate([0, 0, 45]) {
            cube([cable_r, cable_r, length], center = true);
        };
    }
}

cable_tie();
