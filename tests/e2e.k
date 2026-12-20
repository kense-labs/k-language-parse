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
    print("E2E OK");
}
