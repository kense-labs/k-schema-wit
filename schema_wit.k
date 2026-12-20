namespace schema_wit;

import std;
import .internal.schema_wit_core;

struct WitWorld {
    pkg:        u8[..47] = "",
    world_name: u8[..31] = "",
    imports:    i64      = 0,
    exports:    i64      = 0,
}

fn wit_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_kebab_name"; }
    if rc == 2 { return "syntax_error"; }
    return "missing_world";
}

fn read_world(wit: const u8[:], out: WitWorld&) -> i64 {
    var next = WitWorld { .. };
    var in_world = false;
    var closed = false;

    for raw in split(wit, '\n') {
        let line = trim(raw);
        if line.len == 0 || starts_with(line, "//") { continue; }
        if !in_world && starts_with(line, "package ") && ends_with(line, ";") {
            let p = trim(line[8..line.len - 1]);
            if p.len == 0 || p.len > 47 { return 2; }
            next.pkg = p;
        } else if !in_world && starts_with(line, "world ") && ends_with(line, "{") {
            let wname = trim(line[6..line.len - 1]);
            if !schema_wit_core::is_kebab(wname) {
                return 1;
            }
            next.world_name = wname;
            in_world = true;
        } else if in_world && line == "}" {
            in_world = false;
            closed = true;
        } else if in_world && starts_with(line, "import ") && ends_with(line, ";") {
            let nm = trim(line[7..line.len - 1]);
            if !schema_wit_core::is_kebab(nm) { return 1; }
            next.imports += 1;
        } else if in_world && starts_with(line, "export ") && ends_with(line, ";") {
            let nm = trim(line[7..line.len - 1]);
            if !schema_wit_core::is_kebab(nm) { return 1; }
            next.exports += 1;
        } else {
            return 2;
        }
    }
    if !closed || next.world_name.len == 0 {
        return 3;
    }
    out = next;
    return 0;
}
