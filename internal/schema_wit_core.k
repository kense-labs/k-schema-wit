namespace schema_wit_core;

import std;

inline fn is_kebab(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 31 { return false; }
    for i in s.len {
        let b = s[i];
        let ok = (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 45;
        if !ok { return false; }
    }
    return s[0] != 45 && s[s.len - 1] != 45;
}
