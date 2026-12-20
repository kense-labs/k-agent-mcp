import std;
import agent_mcp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ver in 0..2 {
        for cur in -1..5 {
            let res = agent_mcp::list_tools(ver, 3, cur, 2);
            let expected = ver == 1 && cur >= 0 && cur <= 3;
            let post = if expected {
                res.rc == 0 && res.returned >= 0 && res.returned <= 2 && (cur + res.returned) <= 3
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
