import std;
import business_coupon from "..";

fn main() {
    // 100 + 200 = 300, discount=10 -> d0=3, d1=7 (exact sum = 10, no penny lost!)
    let r = business_coupon::distribute_discount(100, 200, 10);
    assert(r.ok && r.alloc0 == 3 && r.alloc1 == 7 && r.alloc0 + r.alloc1 == 10);

    let bad = business_coupon::distribute_discount(100, 200, -5);
    assert(!bad.ok && bad.rc == 1);
    assert(business_coupon::coupon_diagnostic(bad.rc) == "invalid_order_lines_or_discount");
    print("E2E OK");
}
