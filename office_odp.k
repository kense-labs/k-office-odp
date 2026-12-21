namespace office_odp;

import std;
import .internal.office_odp_core;

struct OdpDeck {
    ok:          bool = false,
    rc:          i64  = 0,
    pages:       i64  = 0,
    aspect_x100: i64  = 0,
}

inline fn odp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_odp_page_geometry"; }
    if rc == 2 { return "unsupported_odp_3d_scene"; }
    return "unknown_error";
}

inline fn read_deck(pages: i64, width_mm: i64, height_mm: i64, has_3d_scene: bool) -> OdpDeck {
    if has_3d_scene {
        return OdpDeck { ok: false, rc: 2, .. };
    }
    if pages <= 0 || width_mm <= 0 || height_mm <= 0 {
        return OdpDeck { ok: false, rc: 1, .. };
    }
    return OdpDeck { ok: true, rc: 0, pages: pages, aspect_x100: office_odp_core::aspect_x100(width_mm, height_mm) };
}
