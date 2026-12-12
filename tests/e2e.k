import std;
import doc_yaml from "..";
import doc_yaml.internal.val;

fn main() {
    var p = val::Pool { .. };
    let root, e = doc_yaml::parse(p, "on: push\njobs:\n  test:\n    steps:\n      - run: echo ok\n");
    assert(root >= 0 && e.len == 0); assert(doc_yaml::value(p, doc_yaml::lookup(p, root, "on")) == "push" && doc_yaml::location(p, doc_yaml::lookup(p, root, "jobs")) == 2);
    var q = val::Pool { .. }; let bad, why = doc_yaml::parse(q, "on: push\njobs: a\njobs: b\n"); assert(bad < 0 && find(why, "2 and 3") >= 0);
    print("E2E OK");
}
