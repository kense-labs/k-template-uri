namespace template_uri_core;

import std;

fn is_unreserved(b: u8) -> bool {
    return (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57) || b == 45 || b == 46 || b == 95 || b == 126;
}

fn append_pct_encoded(dst: u8[>..]&, s: const u8[:], allow_slash: bool) {
    let hex = "0123456789ABCDEF";
    for i in s.len {
        let b = s[i];
        if is_unreserved(b) || (allow_slash && b == 47) {
            dst.push(b);
        } else {
            dst.push(37);
            dst.push(hex[(b >> 4) & 0x0f]);
            dst.push(hex[b & 0x0f]);
        }
    }
}
