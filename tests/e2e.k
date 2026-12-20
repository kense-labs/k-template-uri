import std;
import template_uri from "..";

fn main() {
    var out = template_uri::UriOut { .. };
    assert(template_uri::expand_uri("https://api.k{/id}", "id", "a b", out) == 0);
    assert(out.uri[..] == "https://api.k/a%20b" && out.expansions == 1);

    assert(template_uri::expand_uri("https://api.k/{+path}", "path", "v1/items", out) == 0);
    assert(out.uri[..] == "https://api.k/v1/items");

    let rc_op = template_uri::expand_uri("https://api.k/{!id}", "id", "1", out);
    assert(rc_op == 2 && template_uri::uri_diagnostic(rc_op) == "unsupported_operator");

    // Simple {var} expansion & overflow diagnostic
    assert(template_uri::expand_uri("https://api.k/{id}", "id", "a b", out) == 0 && out.uri[..] == "https://api.k/a%20b");
    assert(template_uri::uri_diagnostic(3) == "uri_too_long");
    print("E2E OK");
}
