namespace workflow_matrix;

import std;
import .internal.workflow_matrix_core;

struct MatrixPlan {
    ok:               bool = false,
    rc:               i64  = 0,
    jobs:             i64  = 0,
    excluded_applied: i64  = 0,
}

inline fn matrix_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_matrix_axes"; }
    if rc == 2 { return "matrix_empty_or_exceeds_limit"; }
    return "unknown_error";
}

inline fn expand_axes(axis_a: i64, axis_b: i64, excludes: i64, max_jobs: i64) -> MatrixPlan {
    if axis_a <= 0 || axis_b <= 0 || excludes < 0 || max_jobs <= 0 {
        return MatrixPlan { ok: false, rc: 1, .. };
    }
    let raw = workflow_matrix_core::raw_combos(axis_a, axis_b);
    let eff = raw - excludes;
    let effective = eff;
    if effective <= 0 || effective > max_jobs {
        return MatrixPlan { ok: false, rc: 2, jobs: effective, excluded_applied: excludes };
    }
    return MatrixPlan { ok: true, rc: 0, jobs: effective, excluded_applied: excludes };
}
