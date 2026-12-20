import std;
import office_odp from "..";

fn main() {
    let r = office_odp::read_deck(12, 320, 180, false);
    assert(r.ok && r.pages == 12 && r.aspect_x100 == 177);

    let d3 = office_odp::read_deck(5, 320, 180, true);
    assert(!d3.ok && d3.rc == 2);
    assert(office_odp::odp_diagnostic(d3.rc) == "unsupported_odp_3d_scene");

    let zero = office_odp::read_deck(0, 320, 180, false);
    assert(!zero.ok && zero.rc == 1);
    print("E2E OK");
}
