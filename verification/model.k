import std;
import language_parse from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 4, 16];
    for ni in 0..4 {
        let n = ns[ni];
        for bad_tag in 0..2 {
            var pos: i64[>..] = [];
            for i in 0..n { pos.push(if bad_tag == 1 && i == 0 { 9 } else if i == n - 1 { 3 } else { 4 }); }
            let res = language_parse::parse_sentence(pos[..]);
            let expected = n >= 1 && n <= 16 && bad_tag == 0;
            var post = !expected && res.rc > 0;
            if expected {
                var roots: i64 = 0;
                var no_self = true;
                for i in 0..n {
                    if res.heads[i] == -1 { roots += 1; }
                    if res.heads[i] == i { no_self = false; }
                }
                post = res.rc == 0 && roots == 1 && no_self && res.root_idx == n - 1;
            }
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
