namespace language_parse_core;

import std;

fn find_root(pos_tags: const i64[:], n: i64) -> i64 {
    // Prefer first VERB (3), else first NOUN (4), else index 0
    for i in 0..n { if pos_tags[i] == 3 { return i; } }
    for i in 0..n { if pos_tags[i] == 4 { return i; } }
    return 0;
}
