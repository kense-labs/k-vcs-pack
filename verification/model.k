import std;
import vcs_pack from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t in 0..8 {
        for mode in 0..3 {
            // mode 0: 1-byte non-cont; mode 1: 2-byte cont; mode 2: truncated cont
            var buf: u8[>..] = [];
            if mode == 0 {
                buf.push(((t << 4) | 5) as u8);
            } else if mode == 1 {
                buf.push((128 | (t << 4) | 5) as u8);
                buf.push(2);
            } else {
                buf.push((128 | (t << 4) | 5) as u8);
            }
            let valid_t = (t >= 1 && t <= 4) || t == 6 || t == 7;
            let exp = valid_t && mode != 2;
            let want_sz = if mode == 0 { 5 } else { 5 + (2 << 4) };
            let r = vcs_pack::read_object(buf[..]);
            let post = if exp {
                r.rc == 0 && r.obj_type == t && r.size == want_sz && r.header_bytes == mode + 1
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
