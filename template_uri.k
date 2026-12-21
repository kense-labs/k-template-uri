namespace template_uri;

import std;
import .internal.template_uri_core;

struct UriOut {
    uri:        u8[..255] = "",
    expansions: i64       = 0,
}

fn uri_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unclosed_expression"; }
    if rc == 2 { return "unsupported_operator"; }
    return "uri_too_long";
}

fn expand_uri(tpl: const u8[:], var_name: const u8[:], var_val: const u8[:], out: UriOut&) -> i64 {
    out = UriOut { .. };
    var buf:  u8[>..] = [];
    var exps: i64     = 0;
    var p:    i64     = 0;

    while p < tpl.len {
        if tpl[p] == 123 {
            let rel = find(template_uri_core::_k_sub(tpl[..], p + 1, tpl.len), "}");
            if rel <= 0 { return 1; }
            let expr = template_uri_core::_k_sub(tpl[..], p + 1, p + 1 + rel);
            p = p + 2 + rel;
            var op: u8 = 0;
            var name = expr;
            let b0 = expr[0];
            let is_alpha = (b0 >= 97 && b0 <= 122) || (b0 >= 65 && b0 <= 90);
            if !is_alpha {
                op = b0;
                name = expr[1..];
            }
            if op != 0 && op != 43 && op != 47 {
                return 2;
            }
            if name.len == 0 { return 1; }
            if name == var_name && var_val.len > 0 {
                if op == 47 {
                    buf.push(47);
                    template_uri_core::append_pct_encoded(buf, var_val, false);
                } else if op == 43 {
                    template_uri_core::append_pct_encoded(buf, var_val, true);
                } else {
                    template_uri_core::append_pct_encoded(buf, var_val, false);
                }
                exps += 1;
            }
        } else {
            buf.push(tpl[p]);
            p += 1;
        }
        if buf.len > 255 { return 3; }
    }
    out = UriOut { uri: buf[..], expansions: exps };
    return 0;
}
