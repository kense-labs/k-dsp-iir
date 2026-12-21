namespace dsp_iir_core;

import std;

inline fn iir_step(prev_y: i64, x: i64, alpha: i64) -> i64 {
    return (alpha * x + (1000 - alpha) * prev_y) / 1000;
}
