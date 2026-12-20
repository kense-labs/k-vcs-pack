import std;
import vcs_pack from "..";

fn main() {
    // type=3(blob), cont=1, low4=2; next byte=1 => size = 2 + (1<<4) = 18
    let raw: u8[2] = [(128 | (3 << 4) | 2) as u8, 1];
    let r = vcs_pack::read_object(raw[..]);
    assert(r.ok && r.obj_type == 3 && r.size == 18 && r.header_bytes == 2);

    let bad5: u8[1] = [(5 << 4) as u8];
    let e = vcs_pack::read_object(bad5[..]);
    assert(!e.ok && e.rc == 2);
    assert(vcs_pack::pack_diagnostic(e.rc) == "invalid_pack_object_type");
    print("E2E OK");
}
