import std;
import workflow_matrix from "..";

fn main() {
    let ok = workflow_matrix::expand_axes(3, 2, 1, 8);
    assert(ok.ok && ok.jobs == 5 && ok.excluded_applied == 1);

    let over = workflow_matrix::expand_axes(4, 3, 0, 8);
    assert(!over.ok && over.rc == 2);
    assert(workflow_matrix::matrix_diagnostic(over.rc) == "matrix_empty_or_exceeds_limit");
    assert(workflow_matrix::matrix_diagnostic(99) == "unknown_error");
    let e1 = workflow_matrix::expand_axes(0, 2, 0, 8);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
