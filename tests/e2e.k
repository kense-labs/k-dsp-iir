import std;
import dsp_iir from "..";

fn main() {
    var st = dsp_iir::IirState { y_prev: 0, samples: 0 };
    let r = dsp_iir::filter_sample(st, 1000, 500);
    assert(r.ok && r.y == 500 && st.samples == 1);

    let e = dsp_iir::filter_sample(st, 1000, 1200);
    assert(!e.ok && e.rc == 1 && st.samples == 1);
    assert(dsp_iir::iir_diagnostic(e.rc) == "unstable_iir_coefficient");
    assert(dsp_iir::iir_diagnostic(0) == "ok");
    assert(dsp_iir::iir_diagnostic(1) == "unstable_iir_coefficient");
    assert(dsp_iir::iir_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
