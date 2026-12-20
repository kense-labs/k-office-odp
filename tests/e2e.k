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
    assert(office_odp::odp_diagnostic(0) == "ok");
    assert(office_odp::odp_diagnostic(1) == "invalid_odp_page_geometry");
    assert(office_odp::odp_diagnostic(2) == "unsupported_odp_3d_scene");
    assert(office_odp::odp_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
