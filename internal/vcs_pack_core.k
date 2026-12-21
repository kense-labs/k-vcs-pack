namespace vcs_pack_core;

import std;

// Valid Git pack object types: 1=commit,2=tree,3=blob,4=tag,6=ofs_delta,7=ref_delta (0 and 5 invalid)
inline fn valid_pack_type(t: i64) -> bool {
    return (t >= 1 && t <= 4) || t == 6 || t == 7;
}
