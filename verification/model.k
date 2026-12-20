import std;
import office_odp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pg in 0..3 {
        for w_i in 0..2 {
            for h_i in 0..2 {
                for s3 in 0..2 {
                    let w = w_i * 160;
                    let h = h_i * 90;
                    let exp = s3 == 0 && pg > 0 && w > 0 && h > 0;
                    let r = office_odp::read_deck(pg, w, h, s3 == 1);
                    let post = if exp {
                        r.rc == 0 && r.pages == pg && r.aspect_x100 == (w * 100) / h
                    } else {
                        r.rc > 0 && r.pages == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
