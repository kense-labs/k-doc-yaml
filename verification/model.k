import std;
import doc_yaml from "..";
import doc_yaml.internal.val;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let keys = "abcdefgh"; for i in 64 { var p = val::Pool { .. }; let a = keys[i / 8..i / 8 + 1]; let b = keys[i % 8..i % 8 + 1];
        let root, err = doc_yaml::parse(p, str(a, ": x\n", b, ": y\n")); law(i, i / 8 != i % 8, root >= 0, if root >= 0 { doc_yaml::value(p, doc_yaml::lookup(p, root, a)) == "x" && doc_yaml::value(p, doc_yaml::lookup(p, root, b)) == "y" } else { find(err, "1 and 2") >= 0 }); }
}
