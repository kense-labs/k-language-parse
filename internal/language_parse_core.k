namespace language_parse_core;

import std;

inline fn find_root(pos_tags: const i64[:], n: i64) -> i64 {
    // Prefer first VERB (3), else first NOUN (4), else index 0
    let lim = if n < pos_tags.len { n } else { pos_tags.len }; for i in 0..lim { if pos_tags[i] == 3 { return i; } }
    let lim = if n < pos_tags.len { n } else { pos_tags.len }; for i in 0..lim { if pos_tags[i] == 4 { return i; } }
    return 0;
}
