import std;
import opt_genetic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pops = [2, 4, 8, 16];
    let bits_l = [1, 4, 8];
    for pi in 0..4 {
        let p = pops[pi];
        for bi in 0..3 {
            let b = bits_l[bi];
            let res = opt_genetic::evolve(p, b, 10, 19);
            let expected = p >= 4 && p <= 16 && b >= 2 && b <= 16;
            let post = if expected {
                res.rc == 0 && res.final_best >= res.initial_best && res.final_best <= b
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
