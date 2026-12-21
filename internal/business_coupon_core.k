namespace business_coupon_core;

import std;

inline fn cap_discount(disc: i64, total: i64) -> i64 {
    return if disc > total { total } else { disc };
}
