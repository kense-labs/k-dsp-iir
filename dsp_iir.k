namespace dsp_iir;

import std;
import .internal.dsp_iir_core;

struct IirState {
    y_prev:  i64 = 0,
    samples: i64 = 0,
}

struct IirOutput {
    ok: bool = false,
    rc: i64  = 0,
    y:  i64  = 0,
}

inline fn iir_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unstable_iir_coefficient"; }
    return "unknown_error";
}

inline fn filter_sample(st: IirState&, x: i64, alpha_milli: i64) -> IirOutput {
    if alpha_milli <= 0 || alpha_milli > 1000 {
        return IirOutput { ok: false, rc: 1, .. };
    }
    let y = dsp_iir_core::iir_step(st.y_prev, x, alpha_milli);
    st.y_prev = y;
    st.samples += 1;
    return IirOutput { ok: true, rc: 0, y: y };
}
