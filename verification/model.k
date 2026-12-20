import std;
import schema_wit from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w_ok in 2 {
        for imp_ok in 2 {
            for has_semi in 2 {
                for closed in 2 {
                    var s = str("package k:app;\nworld ");
                    s.append(if w_ok == 1 { "my-world" } else { "MyWorld" });
                    s.append(" {\n  import ");
                    s.append(if imp_ok == 1 { "log-sink" } else { "Bad_Log" });
                    if has_semi == 1 { s.append(";\n"); } else { s.append("\n"); }
                    s.append("  export run;\n");
                    if closed == 1 { s.append("}"); }
                    let expected = w_ok == 1 && imp_ok == 1 && has_semi == 1 && closed == 1;
                    var w = schema_wit::WitWorld { .. };
                    let rc = schema_wit::read_world(s[..], w);
                    let actual = rc == 0;
                    let post = if expected {
                        w.imports == 1 && w.exports == 1 && w.world_name[..] == "my-world"
                    } else {
                        w.world_name[..] == "" && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}
