import std;
import dsp_iir from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let alphas: i64[5] = [0, 250, 500, 1000, 1200];
    for ai in 0..5 {
        for x_i in 0..2 {
            let al = alphas[ai];
            let xv: i64 = if x_i == 0 { 0 } else { 1000 };
            var st = dsp_iir::IirState { y_prev: 0, samples: 0 };
            let res = dsp_iir::filter_sample(st, xv, al);
            let exp = al > 0 && al <= 1000;
            let post = if exp {
                res.rc == 0 && res.y == (al * xv) / 1000 && st.samples == 1
            } else {
                res.rc > 0 && st.samples == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
