import std;
import schema_wit from "..";

fn main() {
    var w = schema_wit::WitWorld { .. };
    let wit = "package kense:http;\nworld proxy-service {\n  import clock-now;\n  export handle-req;\n}";
    assert(schema_wit::read_world(wit, w) == 0);
    assert(w.pkg[..] == "kense:http" && w.world_name[..] == "proxy-service" && w.imports == 1 && w.exports == 1);

    // Uppercase name violates WIT kebab-case rule
    let rc_k = schema_wit::read_world("world BadName {\n  export run;\n}", w);
    assert(rc_k == 1 && schema_wit::wit_diagnostic(rc_k) == "invalid_kebab_name");
    assert(schema_wit::read_world("package kense:http;\n", w) == 3);
    assert(schema_wit::wit_diagnostic(2) == "syntax_error");
    assert(schema_wit::wit_diagnostic(3) == "missing_world");
    print("E2E OK");
}
