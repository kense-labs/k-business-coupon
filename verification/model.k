import std;
import business_coupon from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let l0s: const i64[2] = [0, 100];
    let l1s: const i64[2] = [100, 200];
    let ds:  const i64[4] = [-1, 0, 10, 500];
    for a in 0..2 {
        for b in 0..2 {
            for c in 0..4 {
                let exp = l0s[a] > 0 && ds[c] >= 0;
                let r = business_coupon::distribute_discount(l0s[a], l1s[b], ds[c]);
                let tot = l0s[a] + l1s[b];
                let eff = if ds[c] > tot { tot } else { ds[c] };
                let post = if exp {
                    r.rc == 0 && (r.alloc0 + r.alloc1 == eff) && r.alloc0 <= l0s[a] && r.alloc1 <= l1s[b]
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
