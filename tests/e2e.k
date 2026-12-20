import std;
import opt_genetic from "..";

fn main() {
    let r = opt_genetic::evolve(12, 8, 30, 42);
    assert(r.ok && r.final_best >= r.initial_best && r.final_best <= 8 && r.final_best >= 6);

    let bad = opt_genetic::evolve(2, 8, 10, 42);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_genetic::genetic_diagnostic(bad.rc) == "invalid population size (4..16), bits (2..16), or generations");
    print("E2E OK");
}
