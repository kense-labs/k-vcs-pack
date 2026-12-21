namespace vcs_pack;

import std;
import .internal.vcs_pack_core;

struct PackObjHdr {
    ok:           bool = false,
    rc:           i64  = 0,
    obj_type:     i64  = 0,
    size:         i64  = 0,
    header_bytes: i64  = 0,
}

inline fn pack_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_pack_object_header"; }
    if rc == 2 { return "invalid_pack_object_type"; }
    return "unknown_error";
}

inline fn read_object(data: const u8[:]) -> PackObjHdr {
    if data.len == 0 {
        return PackObjHdr { ok: false, rc: 1, .. };
    }
    let first = data[0] as i64;
    let obj_type = (first >> 4) & 7;
    if !vcs_pack_core::valid_pack_type(obj_type) {
        return PackObjHdr { ok: false, rc: 2, .. };
    }
    var sz:    i64 = first & 15;
    var shift: i64 = 4;
    var pos:   i64 = 1;
    var cont = (first & 128) != 0;
    while cont {
        if pos >= data.len || shift > 28 {
            return PackObjHdr { ok: false, rc: 1, .. };
        }
        let b = data[pos] as i64;
        sz = sz | ((b & 127) << shift);
        shift += 7;
        cont = (b & 128) != 0;
        pos += 1;
    }
    return PackObjHdr { ok: true, rc: 0, obj_type: obj_type, size: sz, header_bytes: pos };
}
