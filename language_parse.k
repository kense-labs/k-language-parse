namespace language_parse;

import std;
import .internal.language_parse_core;

struct DepTree {
    ok:       bool    = false,
    rc:       i64     = 0,
    len:      i64     = 0,
    root_idx: i64     = -1,
    heads:    i64[16] = [-1; 16],
}

inline fn parse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid sentence length (1..16)"; }
    return "invalid POS tag code (expect 1..4)";
}

// pos_tags: 1=NUM, 2=ADV, 3=VERB, 4=NOUN
inline fn parse_sentence(pos_tags: const i64[:]) -> DepTree {
    let n = pos_tags.len;
    if n < 1 || n > 16 {
        return DepTree { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if pos_tags[i] < 1 || pos_tags[i] > 4 {
            return DepTree { ok: false, rc: 2, .. };
        }
    }
    let root = language_parse_core::find_root(pos_tags, n);
    var out = DepTree { ok: true, rc: 0, len: n, root_idx: root, .. };
    for i in 0..n {
        if i == root {
            out.heads[i] = -1;
        } else if pos_tags[i] == 2 && i + 1 < n && pos_tags[i + 1] == 3 {
            out.heads[i] = i + 1;
        } else {
            out.heads[i] = root;
        }
    }
    return out;
}
