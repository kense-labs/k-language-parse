import std;
import language_parse from "..";

fn main() {
    let pos = [4, 2, 3, 4];
    let t = language_parse::parse_sentence(pos[..]);
    assert(t.ok && t.root_idx == 2 && t.heads[2] == -1 && t.heads[1] == 2 && t.heads[0] == 2);

    var empty: i64[>..] = [];
    let bad = language_parse::parse_sentence(empty[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(language_parse::parse_diagnostic(bad.rc) == "invalid sentence length (1..16)");

    let bad_tag = [1, 9];
    let b2 = language_parse::parse_sentence(bad_tag[..]);
    assert(!b2.ok && b2.rc == 2);
    assert(language_parse::parse_diagnostic(0) == "ok");
    assert(language_parse::parse_diagnostic(2) == "invalid POS tag code (expect 1..4)");
    let noun_only = [1, 4];
    let tn = language_parse::parse_sentence(noun_only[..]);
    assert(tn.ok && tn.root_idx == 1);
    let num_only = [1, 2];
    let t0 = language_parse::parse_sentence(num_only[..]);
    assert(t0.ok && t0.root_idx == 0);
    print("E2E OK");
}
