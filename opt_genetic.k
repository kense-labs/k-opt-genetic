namespace opt_genetic;

import std;
import .internal.opt_genetic_core;

struct GeneticResult {
    ok:           bool = false,
    rc:           i64  = 0,
    initial_best: i64  = 0,
    final_best:   i64  = 0,
    best_genome:  i64  = 0,
}

inline fn genetic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid population size (4..16), bits (2..16), or generations";
}

inline fn evolve(pop_size: i64, bits: i64, gens: i64, seed: i64) -> GeneticResult {
    if pop_size < 4 || pop_size > 16 || bits < 2 || bits > 16 || gens < 1 {
        return GeneticResult { ok: false, rc: 1, .. };
    }
    var st = if seed <= 0 { 1 } else { seed & 2147483647 };
    let mask = (1 << bits) - 1;
    var pop:      i64[16] = [0; 16];
    var best_fit: i64     = -1;
    var best_g:   i64     = 0;
    for i in 0..pop_size {
        pop[i] = opt_genetic_core::lcg_next(st) & mask;
        let f = opt_genetic_core::popcount(pop[i], bits);
        if f > best_fit { best_fit = f; best_g = pop[i]; }
    }
    let init_best = best_fit;
    var next_pop: i64[16] = [0; 16];
    for g in 0..gens {
        next_pop[0] = best_g; // Elitism
        for i in 1..pop_size {
            let p1 = pop[opt_genetic_core::lcg_next(st) % pop_size];
            let p2 = pop[opt_genetic_core::lcg_next(st) % pop_size];
            let cut = 1 + (opt_genetic_core::lcg_next(st) % (bits - 1));
            let lo_mask = (1 << cut) - 1;
            var child = (p1 & lo_mask) | (p2 & (mask ^ lo_mask));
            let mut_bit = opt_genetic_core::lcg_next(st) % bits;
            child = child ^ (1 << mut_bit);
            next_pop[i] = child & mask;
        }
        for i in 0..pop_size {
            pop[i] = next_pop[i];
            let f = opt_genetic_core::popcount(pop[i], bits);
            if f > best_fit { best_fit = f; best_g = pop[i]; }
        }
    }
    return GeneticResult { ok: true, rc: 0, initial_best: init_best, final_best: best_fit, best_genome: best_g };
}
