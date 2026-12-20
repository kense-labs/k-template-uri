import std;
import template_uri from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op_i in 4 {
        for closed in 2 {
            for non_empty in 2 {
                // 0=simple, 1=+, 2=/, 3=! (invalid)
                let pfx = if op_i == 0 { "" } else if op_i == 1 { "+" } else if op_i == 2 { "/" } else { "!" };
                var tpl = str("u:");
                tpl.append("{");
                tpl.append(pfx);
                tpl.append("k");
                if closed == 1 { tpl.append("}"); }
                let val = if non_empty == 1 { "a/b" } else { "" };
                let expected = closed == 1 && op_i < 3;
                var out = template_uri::UriOut { .. };
                let rc = template_uri::expand_uri(tpl[..], "k", val, out);
                let actual = rc == 0;
                let want = if non_empty == 0 {
                    "u:"
                } else if op_i == 0 {
                    "u:a%2Fb"
                } else if op_i == 1 {
                    "u:a/b"
                } else {
                    "u:/a%2Fb"
                };
                let post = if expected { out.uri[..] == want } else { out.uri[..] == "" && rc != 0 };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
