import std;
import workflow_matrix from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a in 0..4 {
        for b in 1..4 {
            for ex in 0..3 {
                let raw = a * b;
                let eff = raw - ex;
                let exp = a > 0 && eff > 0 && eff <= 6;
                let r = workflow_matrix::expand_axes(a, b, ex, 6);
                let post = if exp { r.rc == 0 && r.jobs == eff && r.excluded_applied == ex } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
