namespace business_coupon;

import std;
import .internal.business_coupon_core;

struct CouponAlloc {
    ok:                 bool = false,
    rc:                 i64  = 0,
    alloc0:             i64  = 0,
    alloc1:             i64  = 0,
    effective_discount: i64  = 0,
}

inline fn coupon_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_order_lines_or_discount";
}

inline fn distribute_discount(line0: i64, line1: i64, discount: i64) -> CouponAlloc {
    if line0 <= 0 || line1 <= 0 || discount < 0 {
        return CouponAlloc { ok: false, rc: 1, .. };
    }
    let total = line0 + line1;
    let eff_disc = business_coupon_core::cap_discount(discount, total);
    let d0 = (line0 * eff_disc) / total;
    let d1 = eff_disc - d0;
    return CouponAlloc { ok: true, rc: 0, alloc0: d0, alloc1: d1, effective_discount: eff_disc };
}
