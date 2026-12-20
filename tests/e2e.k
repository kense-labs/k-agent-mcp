import std;
import agent_mcp from "..";

fn main() {
    let p1 = agent_mcp::list_tools(1, 5, 0, 3);
    assert(p1.ok && p1.returned == 3 && p1.has_more && p1.next_cursor == 3);
    let p2 = agent_mcp::list_tools(1, 5, p1.next_cursor, 3);
    assert(p2.ok && p2.returned == 2 && !p2.has_more && p2.next_cursor == -1);

    let bad = agent_mcp::list_tools(2, 5, 0, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(agent_mcp::mcp_diagnostic(bad.rc) == "unsupported MCP protocol version");

    let b2 = agent_mcp::list_tools(1, 5, 0, 0);
    assert(!b2.ok && b2.rc == 2);
    assert(agent_mcp::mcp_diagnostic(0) == "ok");
    assert(agent_mcp::mcp_diagnostic(2) == "invalid cursor or page_size");
    print("E2E OK");
}
